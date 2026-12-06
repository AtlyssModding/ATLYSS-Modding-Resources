Shader "Unlit/panUV"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
		_Color ("Tint Color", Color) = (1,1,1,1)
		_ScrollX ("Scroll X", Range(-200, 200)) = 0
		_ScrollY ("Scroll Y", Range(-200, 200)) = 0
		_Opacity ("Opacity", Range(0, 1)) = 1
	}
	SubShader
	{
		Tags { "QUEUE" = "Transparent-1" "RenderType" = "Transparent" }
		Pass
		{
			Tags { "QUEUE" = "Transparent-1" "RenderType" = "Transparent" }
			Blend SrcAlpha OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			Fog
			{
				Color [unity_FogColor]
				Density [unity_FogDensity]
				Range [unity_FogStart], [unity_FogEnd]
			}
			GpuProgramID 25542

			HLSLPROGRAM

			// https://docs.unity3d.com/Manual/SL-PragmaDirectives.html
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma shader_feature FOG_EXP
			#pragma shader_feature FOG_EXP2
			#pragma shader_feature FOG_LINEAR


			#if !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float _ScrollX;
			float _ScrollY;
			float4 _Time;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[1];
			static float4 vertex_uniform_buffer_2[4];
			static float4 vertex_uniform_buffer_3[21];
			static float4 gl_Position;
			static float4 vertex_input_0;
			static float2 vertex_input_1;
			static float2 vertex_output_0;

			struct Vertex_Stage_Input
			{
				float4 vertex_input_0 : POSITION; // POSITION
				float2 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float2 vertex_output_0 : TEXCOORD; // TEXCOORD
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = mad(vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z));
				vertex_output_0.y = mad(vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w));
				precise float vertex_unnamed_76 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_77 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_78 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_79 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_111 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_76)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_112 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_77)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_113 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_78)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_114 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_79)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_122 = vertex_unnamed_112 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_123 = vertex_unnamed_112 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_124 = vertex_unnamed_112 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_125 = vertex_unnamed_112 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_114, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_113, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_111, vertex_unnamed_122)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_114, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_113, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_111, vertex_unnamed_123)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_114, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_113, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_111, vertex_unnamed_124)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_114, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_113, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_111, vertex_unnamed_125)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_ScrollX, vertex_uniform_buffer_0[4][1], vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_0[4] = float4(vertex_uniform_buffer_0[4][0], _ScrollY, vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_1[0] = float4(_Time[0], _Time[1], _Time[2], _Time[3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				return stage_output;
			}


			float4 _Color;
			float _Opacity;

			static float4 fragment_uniform_buffer_0[5];
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

			static float2 fragment_input_0;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float2 fragment_input_0 : TEXCOORD; // TEXCOORD
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float4 fragment_unnamed_38 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_0.x, fragment_input_0.y));
				precise float fragment_unnamed_52 = fragment_unnamed_38.x * fragment_uniform_buffer_0[3u].x;
				precise float fragment_unnamed_53 = fragment_unnamed_38.y * fragment_uniform_buffer_0[3u].y;
				precise float fragment_unnamed_54 = fragment_unnamed_38.z * fragment_uniform_buffer_0[3u].z;
				precise float fragment_unnamed_55 = fragment_unnamed_38.w * fragment_uniform_buffer_0[3u].w;
				precise float fragment_unnamed_60 = fragment_unnamed_55 * fragment_uniform_buffer_0[4u].z;
				fragment_output_0.w = fragment_unnamed_60;
				fragment_output_0.x = fragment_unnamed_52;
				fragment_output_0.y = fragment_unnamed_53;
				fragment_output_0.z = fragment_unnamed_54;
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _Opacity, fragment_uniform_buffer_0[4][3]);

				fragment_input_0 = stage_input.fragment_input_0;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float _ScrollX;
			float _ScrollY;
			float4 _ProjectionParams;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[6];
			static float4 vertex_uniform_buffer_2[4];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float4 vertex_input_0;
			static float2 vertex_input_1;
			static float2 vertex_output_0;
			static float vertex_output_0;

			struct Vertex_Stage_Input
			{
				float4 vertex_input_0 : POSITION; // POSITION
				float2 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float2 vertex_output_0 : TEXCOORD; // TEXCOORD
				float vertex_output_0 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_56 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_57 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_58 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_59 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_92 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_56)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_93 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_57)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_94 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_58)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_95 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_59)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_103 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_104 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_105 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_106 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].w;
				float vertex_unnamed_138 = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_92, vertex_unnamed_105)));
				precise float vertex_unnamed_143 = vertex_unnamed_138 / vertex_uniform_buffer_1[5u].y;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_92, vertex_unnamed_103)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_92, vertex_unnamed_104)));
				gl_Position.z = vertex_unnamed_138;
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_92, vertex_unnamed_106)));
				precise float vertex_unnamed_148 = (-0.0f) - vertex_unnamed_143;
				precise float vertex_unnamed_150 = vertex_unnamed_148 + 1.0f;
				precise float vertex_unnamed_155 = vertex_unnamed_150 * vertex_uniform_buffer_1[5u].z;
				vertex_output_0 = mad(max(vertex_unnamed_155, 0.0f), vertex_uniform_buffer_4[1u].z, vertex_uniform_buffer_4[1u].w);
				vertex_output_0.x = mad(vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z));
				vertex_output_0.y = mad(vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_ScrollX, vertex_uniform_buffer_0[4][1], vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_0[4] = float4(vertex_uniform_buffer_0[4][0], _ScrollY, vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_1[5] = float4(_ProjectionParams[0], _ProjectionParams[1], _ProjectionParams[2], _ProjectionParams[3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_0 = vertex_output_0;
				return stage_output;
			}


			float4 _Color;
			float _Opacity;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

			static float2 fragment_input_0;
			static float fragment_input_0;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float2 fragment_input_0 : TEXCOORD; // TEXCOORD
				float fragment_input_0 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float fragment_unnamed_39 = clamp(fragment_input_0, 0.0f, 1.0f);
				float4 fragment_unnamed_47 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_0.x, fragment_input_0.y));
				precise float fragment_unnamed_63 = (-0.0f) - fragment_uniform_buffer_1[0u].x;
				precise float fragment_unnamed_66 = (-0.0f) - fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_68 = (-0.0f) - fragment_uniform_buffer_1[0u].z;
				precise float fragment_unnamed_75 = fragment_unnamed_47.w * fragment_uniform_buffer_0[3u].w;
				precise float fragment_unnamed_80 = fragment_unnamed_75 * fragment_uniform_buffer_0[4u].z;
				fragment_output_0.w = fragment_unnamed_80;
				fragment_output_0.x = mad(fragment_unnamed_39, mad(fragment_unnamed_47.x, fragment_uniform_buffer_0[3u].x, fragment_unnamed_63), fragment_uniform_buffer_1[0u].x);
				fragment_output_0.y = mad(fragment_unnamed_39, mad(fragment_unnamed_47.y, fragment_uniform_buffer_0[3u].y, fragment_unnamed_66), fragment_uniform_buffer_1[0u].y);
				fragment_output_0.z = mad(fragment_unnamed_39, mad(fragment_unnamed_47.z, fragment_uniform_buffer_0[3u].z, fragment_unnamed_68), fragment_uniform_buffer_1[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _Opacity, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_0 = stage_input.fragment_input_0;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_EXP) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float _ScrollX;
			float _ScrollY;
			float4 _ProjectionParams;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[6];
			static float4 vertex_uniform_buffer_2[4];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float4 vertex_input_0;
			static float2 vertex_input_1;
			static float2 vertex_output_0;
			static float vertex_output_0;

			struct Vertex_Stage_Input
			{
				float4 vertex_input_0 : POSITION; // POSITION
				float2 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float2 vertex_output_0 : TEXCOORD; // TEXCOORD
				float vertex_output_0 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_56 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_57 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_58 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_59 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_92 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_56)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_93 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_57)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_94 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_58)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_95 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_59)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_103 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_104 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_105 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_106 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].w;
				float vertex_unnamed_138 = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_92, vertex_unnamed_105)));
				precise float vertex_unnamed_143 = vertex_unnamed_138 / vertex_uniform_buffer_1[5u].y;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_92, vertex_unnamed_103)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_92, vertex_unnamed_104)));
				gl_Position.z = vertex_unnamed_138;
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_92, vertex_unnamed_106)));
				precise float vertex_unnamed_148 = (-0.0f) - vertex_unnamed_143;
				precise float vertex_unnamed_150 = vertex_unnamed_148 + 1.0f;
				precise float vertex_unnamed_155 = vertex_unnamed_150 * vertex_uniform_buffer_1[5u].z;
				precise float vertex_unnamed_161 = max(vertex_unnamed_155, 0.0f) * vertex_uniform_buffer_4[1u].y;
				precise float vertex_unnamed_162 = (-0.0f) - vertex_unnamed_161;
				vertex_output_0 = exp2(vertex_unnamed_162);
				vertex_output_0.x = mad(vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z));
				vertex_output_0.y = mad(vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_ScrollX, vertex_uniform_buffer_0[4][1], vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_0[4] = float4(vertex_uniform_buffer_0[4][0], _ScrollY, vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_1[5] = float4(_ProjectionParams[0], _ProjectionParams[1], _ProjectionParams[2], _ProjectionParams[3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_0 = vertex_output_0;
				return stage_output;
			}


			float4 _Color;
			float _Opacity;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

			static float2 fragment_input_0;
			static float fragment_input_0;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float2 fragment_input_0 : TEXCOORD; // TEXCOORD
				float fragment_input_0 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float fragment_unnamed_39 = clamp(fragment_input_0, 0.0f, 1.0f);
				float4 fragment_unnamed_47 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_0.x, fragment_input_0.y));
				precise float fragment_unnamed_63 = (-0.0f) - fragment_uniform_buffer_1[0u].x;
				precise float fragment_unnamed_66 = (-0.0f) - fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_68 = (-0.0f) - fragment_uniform_buffer_1[0u].z;
				precise float fragment_unnamed_75 = fragment_unnamed_47.w * fragment_uniform_buffer_0[3u].w;
				precise float fragment_unnamed_80 = fragment_unnamed_75 * fragment_uniform_buffer_0[4u].z;
				fragment_output_0.w = fragment_unnamed_80;
				fragment_output_0.x = mad(fragment_unnamed_39, mad(fragment_unnamed_47.x, fragment_uniform_buffer_0[3u].x, fragment_unnamed_63), fragment_uniform_buffer_1[0u].x);
				fragment_output_0.y = mad(fragment_unnamed_39, mad(fragment_unnamed_47.y, fragment_uniform_buffer_0[3u].y, fragment_unnamed_66), fragment_uniform_buffer_1[0u].y);
				fragment_output_0.z = mad(fragment_unnamed_39, mad(fragment_unnamed_47.z, fragment_uniform_buffer_0[3u].z, fragment_unnamed_68), fragment_uniform_buffer_1[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _Opacity, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_0 = stage_input.fragment_input_0;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_EXP) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)


			#if defined(FOG_EXP2) && !defined(FOG_LINEAR) && !defined(FOG_EXP)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float _ScrollX;
			float _ScrollY;
			float4 _ProjectionParams;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[6];
			static float4 vertex_uniform_buffer_2[4];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float4 vertex_input_0;
			static float2 vertex_input_1;
			static float2 vertex_output_0;
			static float vertex_output_0;

			struct Vertex_Stage_Input
			{
				float4 vertex_input_0 : POSITION; // POSITION
				float2 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float2 vertex_output_0 : TEXCOORD; // TEXCOORD
				float vertex_output_0 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_56 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_57 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_58 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_59 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_92 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_56)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_93 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_57)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_94 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_58)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_95 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_59)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_103 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_104 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_105 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_106 = vertex_unnamed_93 * vertex_uniform_buffer_3[18u].w;
				float vertex_unnamed_138 = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_92, vertex_unnamed_105)));
				precise float vertex_unnamed_143 = vertex_unnamed_138 / vertex_uniform_buffer_1[5u].y;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_92, vertex_unnamed_103)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_92, vertex_unnamed_104)));
				gl_Position.z = vertex_unnamed_138;
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_95, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_94, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_92, vertex_unnamed_106)));
				precise float vertex_unnamed_148 = (-0.0f) - vertex_unnamed_143;
				precise float vertex_unnamed_150 = vertex_unnamed_148 + 1.0f;
				precise float vertex_unnamed_155 = vertex_unnamed_150 * vertex_uniform_buffer_1[5u].z;
				precise float vertex_unnamed_161 = max(vertex_unnamed_155, 0.0f) * vertex_uniform_buffer_4[1u].x;
				precise float vertex_unnamed_162 = (-0.0f) - vertex_unnamed_161;
				precise float vertex_unnamed_163 = vertex_unnamed_161 * vertex_unnamed_162;
				vertex_output_0 = exp2(vertex_unnamed_163);
				vertex_output_0.x = mad(vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z));
				vertex_output_0.y = mad(vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_1[0u].y, mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_ScrollX, vertex_uniform_buffer_0[4][1], vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_0[4] = float4(vertex_uniform_buffer_0[4][0], _ScrollY, vertex_uniform_buffer_0[4][2], vertex_uniform_buffer_0[4][3]);

				vertex_uniform_buffer_1[5] = float4(_ProjectionParams[0], _ProjectionParams[1], _ProjectionParams[2], _ProjectionParams[3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_0 = vertex_output_0;
				return stage_output;
			}


			float4 _Color;
			float _Opacity;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

			static float2 fragment_input_0;
			static float fragment_input_0;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float2 fragment_input_0 : TEXCOORD; // TEXCOORD
				float fragment_input_0 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float fragment_unnamed_39 = clamp(fragment_input_0, 0.0f, 1.0f);
				float4 fragment_unnamed_47 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_0.x, fragment_input_0.y));
				precise float fragment_unnamed_63 = (-0.0f) - fragment_uniform_buffer_1[0u].x;
				precise float fragment_unnamed_66 = (-0.0f) - fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_68 = (-0.0f) - fragment_uniform_buffer_1[0u].z;
				precise float fragment_unnamed_75 = fragment_unnamed_47.w * fragment_uniform_buffer_0[3u].w;
				precise float fragment_unnamed_80 = fragment_unnamed_75 * fragment_uniform_buffer_0[4u].z;
				fragment_output_0.w = fragment_unnamed_80;
				fragment_output_0.x = mad(fragment_unnamed_39, mad(fragment_unnamed_47.x, fragment_uniform_buffer_0[3u].x, fragment_unnamed_63), fragment_uniform_buffer_1[0u].x);
				fragment_output_0.y = mad(fragment_unnamed_39, mad(fragment_unnamed_47.y, fragment_uniform_buffer_0[3u].y, fragment_unnamed_66), fragment_uniform_buffer_1[0u].y);
				fragment_output_0.z = mad(fragment_unnamed_39, mad(fragment_unnamed_47.z, fragment_uniform_buffer_0[3u].z, fragment_unnamed_68), fragment_uniform_buffer_1[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _Opacity, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_0 = stage_input.fragment_input_0;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_EXP2) && !defined(FOG_LINEAR) && !defined(FOG_EXP)


			// Fallback Shader Code
			#ifndef ANY_SHADER_VARIANT_ACTIVE

			// https://docs.unity3d.com/Manual/SL-UnityShaderVariables.html
			float4x4 unity_MatrixMVP;

			struct Vertex_Stage_Input
			{
				float3 pos : POSITION;
			};

			struct Vertex_Stage_Output
			{
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.pos = mul(unity_MatrixMVP, float4(input.pos, 1.0));
				return output;
			}

			float4 frag(Vertex_Stage_Output input) : SV_TARGET
			{
				// Output solid grey color (e.g., 50% grey)
				return float4(0.5, 0.5, 0.5, 1.0); // RGBA
			}

			#endif // !ANY_SHADER_VARIANT_ACTIVE


			ENDHLSL
		}
	}
}
