Shader "Unlit/QuakeLiquid"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
		_WaveFrequency ("Wave Frequency", Float) = 0.5
		_WaveScale ("Wave Scale", Float) = 0.8
		_WaveAmplitude ("Wave Amplitude", Float) = 0.15
		_Color ("Color (RGBA)", Color) = (1,1,1,1)
	}
	SubShader
	{
		LOD 200
		Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent-2" "RenderType" = "Transparent" }
		Pass
		{
			LOD 200
			Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent-2" "RenderType" = "Transparent" }
			Blend SrcAlpha OneMinusSrcAlpha
			ZWrite Off
			Cull Off
			Fog
			{
				Color [unity_FogColor]
				Density [unity_FogDensity]
				Range [unity_FogStart], [unity_FogEnd]
			}
			GpuProgramID 54918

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
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[3];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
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
				vertex_output_0.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_0.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				precise float vertex_unnamed_63 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_64 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_65 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_66 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_97 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_63)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_98 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_64)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_99 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_65)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_100 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_66)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_108 = vertex_unnamed_98 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_109 = vertex_unnamed_98 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_110 = vertex_unnamed_98 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_111 = vertex_unnamed_98 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_100, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_99, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_97, vertex_unnamed_108)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_100, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_99, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_97, vertex_unnamed_109)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_100, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_99, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_97, vertex_unnamed_110)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_100, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_99, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_97, vertex_unnamed_111)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				return stage_output;
			}


			float4 _Color;
			float _WaveScale;
			float _WaveAmplitude;
			float _WaveFrequency;
			float4 _Time;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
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
				precise float fragment_unnamed_42 = fragment_uniform_buffer_0[4u].z * fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_54 = mad(fragment_input_0.y, fragment_uniform_buffer_0[4u].x, fragment_unnamed_42) * 3.1415927410125732421875f;
				precise float fragment_unnamed_56 = mad(fragment_input_0.x, fragment_uniform_buffer_0[4u].x, fragment_unnamed_42) * 3.1415927410125732421875f;
				float4 fragment_unnamed_71 = _MainTex.Sample(sampler_MainTex, float2(mad(sin(fragment_unnamed_54), fragment_uniform_buffer_0[4u].y, fragment_input_0.x), mad(sin(fragment_unnamed_56), fragment_uniform_buffer_0[4u].y, fragment_input_0.y)));
				precise float fragment_unnamed_84 = fragment_unnamed_71.x * fragment_uniform_buffer_0[3u].x;
				precise float fragment_unnamed_85 = fragment_unnamed_71.y * fragment_uniform_buffer_0[3u].y;
				precise float fragment_unnamed_86 = fragment_unnamed_71.z * fragment_uniform_buffer_0[3u].z;
				precise float fragment_unnamed_87 = fragment_unnamed_71.w * fragment_uniform_buffer_0[3u].w;
				fragment_output_0.x = fragment_unnamed_84;
				fragment_output_0.y = fragment_unnamed_85;
				fragment_output_0.z = fragment_unnamed_86;
				fragment_output_0.w = fragment_unnamed_87;
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(_WaveScale, fragment_uniform_buffer_0[4][1], fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], _WaveAmplitude, fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _WaveFrequency, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(_Time[0], _Time[1], _Time[2], _Time[3]);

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
			float4 _ProjectionParams;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[3];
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
				precise float vertex_unnamed_91 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_56)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_92 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_57)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_93 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_58)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_94 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_59)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_102 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_103 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_104 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_105 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].w;
				float vertex_unnamed_137 = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_91, vertex_unnamed_104)));
				precise float vertex_unnamed_143 = vertex_unnamed_137 / vertex_uniform_buffer_1[5u].y;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_91, vertex_unnamed_102)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_91, vertex_unnamed_103)));
				gl_Position.z = vertex_unnamed_137;
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_91, vertex_unnamed_105)));
				precise float vertex_unnamed_148 = (-0.0f) - vertex_unnamed_143;
				precise float vertex_unnamed_150 = vertex_unnamed_148 + 1.0f;
				precise float vertex_unnamed_155 = vertex_unnamed_150 * vertex_uniform_buffer_1[5u].z;
				vertex_output_0 = mad(max(vertex_unnamed_155, 0.0f), vertex_uniform_buffer_4[1u].z, vertex_uniform_buffer_4[1u].w);
				vertex_output_0.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_0.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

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
			float _WaveScale;
			float _WaveAmplitude;
			float _WaveFrequency;
			float4 _Time;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
			static float4 fragment_uniform_buffer_2[1];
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
				precise float fragment_unnamed_48 = fragment_uniform_buffer_0[4u].z * fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_59 = mad(fragment_input_0.y, fragment_uniform_buffer_0[4u].x, fragment_unnamed_48) * 3.1415927410125732421875f;
				precise float fragment_unnamed_61 = mad(fragment_input_0.x, fragment_uniform_buffer_0[4u].x, fragment_unnamed_48) * 3.1415927410125732421875f;
				float4 fragment_unnamed_76 = _MainTex.Sample(sampler_MainTex, float2(mad(sin(fragment_unnamed_59), fragment_uniform_buffer_0[4u].y, fragment_input_0.x), mad(sin(fragment_unnamed_61), fragment_uniform_buffer_0[4u].y, fragment_input_0.y)));
				precise float fragment_unnamed_91 = (-0.0f) - fragment_uniform_buffer_2[0u].x;
				precise float fragment_unnamed_94 = (-0.0f) - fragment_uniform_buffer_2[0u].y;
				precise float fragment_unnamed_96 = (-0.0f) - fragment_uniform_buffer_2[0u].z;
				precise float fragment_unnamed_103 = fragment_unnamed_76.w * fragment_uniform_buffer_0[3u].w;
				fragment_output_0.w = fragment_unnamed_103;
				float fragment_unnamed_108 = clamp(fragment_input_0, 0.0f, 1.0f);
				fragment_output_0.x = mad(fragment_unnamed_108, mad(fragment_unnamed_76.x, fragment_uniform_buffer_0[3u].x, fragment_unnamed_91), fragment_uniform_buffer_2[0u].x);
				fragment_output_0.y = mad(fragment_unnamed_108, mad(fragment_unnamed_76.y, fragment_uniform_buffer_0[3u].y, fragment_unnamed_94), fragment_uniform_buffer_2[0u].y);
				fragment_output_0.z = mad(fragment_unnamed_108, mad(fragment_unnamed_76.z, fragment_uniform_buffer_0[3u].z, fragment_unnamed_96), fragment_uniform_buffer_2[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(_WaveScale, fragment_uniform_buffer_0[4][1], fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], _WaveAmplitude, fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _WaveFrequency, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(_Time[0], _Time[1], _Time[2], _Time[3]);

				fragment_uniform_buffer_2[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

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
			float4 _ProjectionParams;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[3];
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
				precise float vertex_unnamed_91 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_56)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_92 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_57)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_93 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_58)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_94 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_59)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_102 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_103 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_104 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_105 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].w;
				float vertex_unnamed_137 = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_91, vertex_unnamed_104)));
				precise float vertex_unnamed_143 = vertex_unnamed_137 / vertex_uniform_buffer_1[5u].y;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_91, vertex_unnamed_102)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_91, vertex_unnamed_103)));
				gl_Position.z = vertex_unnamed_137;
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_91, vertex_unnamed_105)));
				precise float vertex_unnamed_148 = (-0.0f) - vertex_unnamed_143;
				precise float vertex_unnamed_150 = vertex_unnamed_148 + 1.0f;
				precise float vertex_unnamed_155 = vertex_unnamed_150 * vertex_uniform_buffer_1[5u].z;
				precise float vertex_unnamed_161 = max(vertex_unnamed_155, 0.0f) * vertex_uniform_buffer_4[1u].y;
				precise float vertex_unnamed_162 = (-0.0f) - vertex_unnamed_161;
				vertex_output_0 = exp2(vertex_unnamed_162);
				vertex_output_0.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_0.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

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
			float _WaveScale;
			float _WaveAmplitude;
			float _WaveFrequency;
			float4 _Time;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
			static float4 fragment_uniform_buffer_2[1];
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
				precise float fragment_unnamed_48 = fragment_uniform_buffer_0[4u].z * fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_59 = mad(fragment_input_0.y, fragment_uniform_buffer_0[4u].x, fragment_unnamed_48) * 3.1415927410125732421875f;
				precise float fragment_unnamed_61 = mad(fragment_input_0.x, fragment_uniform_buffer_0[4u].x, fragment_unnamed_48) * 3.1415927410125732421875f;
				float4 fragment_unnamed_76 = _MainTex.Sample(sampler_MainTex, float2(mad(sin(fragment_unnamed_59), fragment_uniform_buffer_0[4u].y, fragment_input_0.x), mad(sin(fragment_unnamed_61), fragment_uniform_buffer_0[4u].y, fragment_input_0.y)));
				precise float fragment_unnamed_91 = (-0.0f) - fragment_uniform_buffer_2[0u].x;
				precise float fragment_unnamed_94 = (-0.0f) - fragment_uniform_buffer_2[0u].y;
				precise float fragment_unnamed_96 = (-0.0f) - fragment_uniform_buffer_2[0u].z;
				precise float fragment_unnamed_103 = fragment_unnamed_76.w * fragment_uniform_buffer_0[3u].w;
				fragment_output_0.w = fragment_unnamed_103;
				float fragment_unnamed_108 = clamp(fragment_input_0, 0.0f, 1.0f);
				fragment_output_0.x = mad(fragment_unnamed_108, mad(fragment_unnamed_76.x, fragment_uniform_buffer_0[3u].x, fragment_unnamed_91), fragment_uniform_buffer_2[0u].x);
				fragment_output_0.y = mad(fragment_unnamed_108, mad(fragment_unnamed_76.y, fragment_uniform_buffer_0[3u].y, fragment_unnamed_94), fragment_uniform_buffer_2[0u].y);
				fragment_output_0.z = mad(fragment_unnamed_108, mad(fragment_unnamed_76.z, fragment_uniform_buffer_0[3u].z, fragment_unnamed_96), fragment_uniform_buffer_2[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(_WaveScale, fragment_uniform_buffer_0[4][1], fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], _WaveAmplitude, fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _WaveFrequency, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(_Time[0], _Time[1], _Time[2], _Time[3]);

				fragment_uniform_buffer_2[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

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
			float4 _ProjectionParams;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[3];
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
				precise float vertex_unnamed_91 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_56)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_92 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_57)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_93 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_58)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_94 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_59)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_102 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_103 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_104 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_105 = vertex_unnamed_92 * vertex_uniform_buffer_3[18u].w;
				float vertex_unnamed_137 = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_91, vertex_unnamed_104)));
				precise float vertex_unnamed_143 = vertex_unnamed_137 / vertex_uniform_buffer_1[5u].y;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_91, vertex_unnamed_102)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_91, vertex_unnamed_103)));
				gl_Position.z = vertex_unnamed_137;
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_94, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_93, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_91, vertex_unnamed_105)));
				precise float vertex_unnamed_148 = (-0.0f) - vertex_unnamed_143;
				precise float vertex_unnamed_150 = vertex_unnamed_148 + 1.0f;
				precise float vertex_unnamed_155 = vertex_unnamed_150 * vertex_uniform_buffer_1[5u].z;
				precise float vertex_unnamed_161 = max(vertex_unnamed_155, 0.0f) * vertex_uniform_buffer_4[1u].x;
				precise float vertex_unnamed_162 = (-0.0f) - vertex_unnamed_161;
				precise float vertex_unnamed_163 = vertex_unnamed_161 * vertex_unnamed_162;
				vertex_output_0 = exp2(vertex_unnamed_163);
				vertex_output_0.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_0.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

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
			float _WaveScale;
			float _WaveAmplitude;
			float _WaveFrequency;
			float4 _Time;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[5];
			static float4 fragment_uniform_buffer_1[1];
			static float4 fragment_uniform_buffer_2[1];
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
				precise float fragment_unnamed_48 = fragment_uniform_buffer_0[4u].z * fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_59 = mad(fragment_input_0.y, fragment_uniform_buffer_0[4u].x, fragment_unnamed_48) * 3.1415927410125732421875f;
				precise float fragment_unnamed_61 = mad(fragment_input_0.x, fragment_uniform_buffer_0[4u].x, fragment_unnamed_48) * 3.1415927410125732421875f;
				float4 fragment_unnamed_76 = _MainTex.Sample(sampler_MainTex, float2(mad(sin(fragment_unnamed_59), fragment_uniform_buffer_0[4u].y, fragment_input_0.x), mad(sin(fragment_unnamed_61), fragment_uniform_buffer_0[4u].y, fragment_input_0.y)));
				precise float fragment_unnamed_91 = (-0.0f) - fragment_uniform_buffer_2[0u].x;
				precise float fragment_unnamed_94 = (-0.0f) - fragment_uniform_buffer_2[0u].y;
				precise float fragment_unnamed_96 = (-0.0f) - fragment_uniform_buffer_2[0u].z;
				precise float fragment_unnamed_103 = fragment_unnamed_76.w * fragment_uniform_buffer_0[3u].w;
				fragment_output_0.w = fragment_unnamed_103;
				float fragment_unnamed_108 = clamp(fragment_input_0, 0.0f, 1.0f);
				fragment_output_0.x = mad(fragment_unnamed_108, mad(fragment_unnamed_76.x, fragment_uniform_buffer_0[3u].x, fragment_unnamed_91), fragment_uniform_buffer_2[0u].x);
				fragment_output_0.y = mad(fragment_unnamed_108, mad(fragment_unnamed_76.y, fragment_uniform_buffer_0[3u].y, fragment_unnamed_94), fragment_uniform_buffer_2[0u].y);
				fragment_output_0.z = mad(fragment_unnamed_108, mad(fragment_unnamed_76.z, fragment_uniform_buffer_0[3u].z, fragment_unnamed_96), fragment_uniform_buffer_2[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[3] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_uniform_buffer_0[4] = float4(_WaveScale, fragment_uniform_buffer_0[4][1], fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], _WaveAmplitude, fragment_uniform_buffer_0[4][2], fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_0[4] = float4(fragment_uniform_buffer_0[4][0], fragment_uniform_buffer_0[4][1], _WaveFrequency, fragment_uniform_buffer_0[4][3]);

				fragment_uniform_buffer_1[0] = float4(_Time[0], _Time[1], _Time[2], _Time[3]);

				fragment_uniform_buffer_2[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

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
