Shader "Atlyss/PanUV"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Color ("Tint Color", Color) = (1.0, 1.0, 1.0, 1.0)
        _PanSpeed ("Pan Speed (X, Y)", Vector) = (0.5, 0.0, 0.0, 0.0)
        _Opacity ("Transparency", Range(0.0, 1.0)) = 1.0
        [Enum(UnityEngine.Rendering.CullMode)] _Cull ("Cull Mode", Float) = 1
    }
    SubShader
    {
        Tags
        {
            "Queue" = "Transparent"
            "RenderType" = "Transparent"
            "IgnoreProjector" = "True"
        }

        Blend SrcAlpha OneMinusSrcAlpha
        ZWrite OFF
        Cull [_Cull]

        Pass
        {
            CGPROGRAM

            #pragma vertex Vert
            #pragma fragment Frag

            #pragma multi_compile_fog

            #include "UnityCG.cginc"

            struct Attributes
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct Varyings
            {
                float4 vertex : SV_POSITION;
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;
            float4 _Color;
            float2 _PanSpeed;
            float _Opacity;

            Varyings Vert(Attributes v)
            {
                Varyings o;

                o.vertex = UnityObjectToClipPos(v.vertex);
                float2 scrollOffset = (_PanSpeed * _Time.y);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex) + scrollOffset;

                UNITY_TRANSFER_FOG(o, o.vertex);
                return o;
            }

            fixed4 Frag(Varyings i) : SV_Target
            {
                fixed4 col = tex2D(_MainTex, i.uv) * _Color;
                col.a *= _Opacity;

                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }

            ENDCG
        }
    }
}