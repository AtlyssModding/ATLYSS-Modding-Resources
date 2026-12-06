Shader "Custom/Particle Additive"
{
	Properties
	{
		_MainTexture ("Particle Texture (Alpha8)", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent+3000" "RenderType" = "Transparent" }
		Pass
		{
			Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent+3000" "RenderType" = "Transparent" }
			Blend SrcAlpha One
			ZWrite Off
			Cull Off
			Fog
			{
				Mode Off
			}
			GpuProgramID 64969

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

			float4 _MainTexture_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[3];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float4 vertex_input_1;
			static float3 vertex_input_2;
			static float4 vertex_output_0;
			static float2 vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float4 vertex_input_1 : COLOR; // COLOR
				float3 vertex_input_2 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = clamp(vertex_input_1.x, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_input_1.y, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_input_1.z, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_1.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_2.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_2.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				precise float vertex_unnamed_84 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_85 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_86 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_87 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_118 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_84)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_119 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_85)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_120 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_86)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_121 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_87)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_129 = vertex_unnamed_119 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_130 = vertex_unnamed_119 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_131 = vertex_unnamed_119 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_132 = vertex_unnamed_119 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_121, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_120, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_118, vertex_unnamed_129)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_121, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_120, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_118, vertex_unnamed_130)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_121, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_120, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_118, vertex_unnamed_131)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_121, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_120, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_118, vertex_unnamed_132)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTexture_ST[0], _MainTexture_ST[1], _MainTexture_ST[2], _MainTexture_ST[3]);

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
				vertex_input_2 = stage_input.vertex_input_2;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			Texture2D<float4> _MainTexture;
			SamplerState sampler_MainTexture;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				precise float fragment_unnamed_40 = _MainTexture.Sample(sampler_MainTexture, float2(fragment_input_1.x, fragment_input_1.y)).w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_40;
				fragment_output_0.x = fragment_input_0.x;
				fragment_output_0.y = fragment_input_0.y;
				fragment_output_0.z = fragment_input_0.z;
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTexture_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[3];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 vertex_uniform_buffer_3[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float4 vertex_input_1;
			static float3 vertex_input_2;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float4 vertex_input_1 : COLOR; // COLOR
				float3 vertex_input_2 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = clamp(vertex_input_1.x, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_input_1.y, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_input_1.z, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_1.w, 0.0f, 1.0f);
				precise float vertex_unnamed_74 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_75 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_76 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_115 = mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[1u].x, vertex_unnamed_74))) * vertex_input_0.y;
				precise float vertex_unnamed_116 = mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[1u].x, vertex_unnamed_75))) * vertex_input_0.y;
				precise float vertex_unnamed_117 = mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[1u].x, vertex_unnamed_76))) * vertex_input_0.y;
				precise float vertex_unnamed_126 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_127 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_128 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_175 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_176 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_177 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_224 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_225 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_226 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_260 = mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[2u].x, vertex_unnamed_175))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[0u].x, vertex_unnamed_126))), vertex_input_0.x, vertex_unnamed_115)) + mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[3u].x, vertex_unnamed_224)));
				precise float vertex_unnamed_261 = mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[2u].x, vertex_unnamed_176))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[0u].x, vertex_unnamed_127))), vertex_input_0.x, vertex_unnamed_116)) + mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[3u].x, vertex_unnamed_225)));
				precise float vertex_unnamed_262 = mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[2u].x, vertex_unnamed_177))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[0u].x, vertex_unnamed_128))), vertex_input_0.x, vertex_unnamed_117)) + mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[3u].x, vertex_unnamed_226)));
				vertex_output_1 = clamp(mad(sqrt(dot(float3(vertex_unnamed_260, vertex_unnamed_261, vertex_unnamed_262), float3(vertex_unnamed_260, vertex_unnamed_261, vertex_unnamed_262))), vertex_uniform_buffer_3[1u].z, vertex_uniform_buffer_3[1u].w), 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_2.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_2.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				precise float vertex_unnamed_299 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_300 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_301 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_302 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_333 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_299)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_334 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_300)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_335 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_301)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_336 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_302)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_344 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_345 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_346 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_347 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_333, vertex_unnamed_344)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_333, vertex_unnamed_345)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_333, vertex_unnamed_346)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_333, vertex_unnamed_347)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTexture_ST[0], _MainTexture_ST[1], _MainTexture_ST[2], _MainTexture_ST[3]);

				vertex_uniform_buffer_1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_3[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[1];
			Texture2D<float4> _MainTexture;
			SamplerState sampler_MainTexture;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float fragment_input_1;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float fragment_input_1 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				precise float fragment_unnamed_45 = _MainTexture.Sample(sampler_MainTexture, float2(fragment_input_1.x, fragment_input_1.y)).w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_45;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_62 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_64 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_65 = fragment_input_0.x + fragment_unnamed_59;
				precise float fragment_unnamed_66 = fragment_input_0.y + fragment_unnamed_62;
				precise float fragment_unnamed_67 = fragment_input_0.z + fragment_unnamed_64;
				fragment_output_0.x = mad(fragment_input_1, fragment_unnamed_65, fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, fragment_unnamed_66, fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, fragment_unnamed_67, fragment_uniform_buffer_0[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_EXP) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTexture_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[3];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 vertex_uniform_buffer_3[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float4 vertex_input_1;
			static float3 vertex_input_2;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float4 vertex_input_1 : COLOR; // COLOR
				float3 vertex_input_2 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = clamp(vertex_input_1.x, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_input_1.y, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_input_1.z, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_1.w, 0.0f, 1.0f);
				precise float vertex_unnamed_74 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_75 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_76 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_115 = mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[1u].x, vertex_unnamed_74))) * vertex_input_0.y;
				precise float vertex_unnamed_116 = mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[1u].x, vertex_unnamed_75))) * vertex_input_0.y;
				precise float vertex_unnamed_117 = mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[1u].x, vertex_unnamed_76))) * vertex_input_0.y;
				precise float vertex_unnamed_126 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_127 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_128 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_175 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_176 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_177 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_224 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_225 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_226 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_260 = mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[2u].x, vertex_unnamed_175))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[0u].x, vertex_unnamed_126))), vertex_input_0.x, vertex_unnamed_115)) + mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[3u].x, vertex_unnamed_224)));
				precise float vertex_unnamed_261 = mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[2u].x, vertex_unnamed_176))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[0u].x, vertex_unnamed_127))), vertex_input_0.x, vertex_unnamed_116)) + mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[3u].x, vertex_unnamed_225)));
				precise float vertex_unnamed_262 = mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[2u].x, vertex_unnamed_177))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[0u].x, vertex_unnamed_128))), vertex_input_0.x, vertex_unnamed_117)) + mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[3u].x, vertex_unnamed_226)));
				precise float vertex_unnamed_270 = sqrt(dot(float3(vertex_unnamed_260, vertex_unnamed_261, vertex_unnamed_262), float3(vertex_unnamed_260, vertex_unnamed_261, vertex_unnamed_262))) * vertex_uniform_buffer_3[1u].y;
				precise float vertex_unnamed_271 = (-0.0f) - vertex_unnamed_270;
				vertex_output_1 = min(exp2(vertex_unnamed_271), 1.0f);
				vertex_output_1.x = mad(vertex_input_2.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_2.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				precise float vertex_unnamed_299 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_300 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_301 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_302 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_333 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_299)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_334 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_300)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_335 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_301)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_336 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_302)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_344 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_345 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_346 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_347 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_333, vertex_unnamed_344)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_333, vertex_unnamed_345)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_333, vertex_unnamed_346)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_333, vertex_unnamed_347)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTexture_ST[0], _MainTexture_ST[1], _MainTexture_ST[2], _MainTexture_ST[3]);

				vertex_uniform_buffer_1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_3[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[1];
			Texture2D<float4> _MainTexture;
			SamplerState sampler_MainTexture;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float fragment_input_1;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float fragment_input_1 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				precise float fragment_unnamed_45 = _MainTexture.Sample(sampler_MainTexture, float2(fragment_input_1.x, fragment_input_1.y)).w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_45;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_62 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_64 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_65 = fragment_input_0.x + fragment_unnamed_59;
				precise float fragment_unnamed_66 = fragment_input_0.y + fragment_unnamed_62;
				precise float fragment_unnamed_67 = fragment_input_0.z + fragment_unnamed_64;
				fragment_output_0.x = mad(fragment_input_1, fragment_unnamed_65, fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, fragment_unnamed_66, fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, fragment_unnamed_67, fragment_uniform_buffer_0[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_EXP) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)


			#if defined(FOG_EXP2) && !defined(FOG_LINEAR) && !defined(FOG_EXP)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTexture_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[3];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 vertex_uniform_buffer_3[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float4 vertex_input_1;
			static float3 vertex_input_2;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float4 vertex_input_1 : COLOR; // COLOR
				float3 vertex_input_2 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = clamp(vertex_input_1.x, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_input_1.y, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_input_1.z, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_1.w, 0.0f, 1.0f);
				precise float vertex_unnamed_74 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_75 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_76 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_115 = mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[1u].x, vertex_unnamed_74))) * vertex_input_0.y;
				precise float vertex_unnamed_116 = mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[1u].x, vertex_unnamed_75))) * vertex_input_0.y;
				precise float vertex_unnamed_117 = mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[1u].x, vertex_unnamed_76))) * vertex_input_0.y;
				precise float vertex_unnamed_126 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_127 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_128 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_175 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_176 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_177 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_224 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_225 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_226 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_260 = mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[2u].x, vertex_unnamed_175))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[0u].x, vertex_unnamed_126))), vertex_input_0.x, vertex_unnamed_115)) + mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[3u].x, vertex_unnamed_224)));
				precise float vertex_unnamed_261 = mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[2u].x, vertex_unnamed_176))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[0u].x, vertex_unnamed_127))), vertex_input_0.x, vertex_unnamed_116)) + mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[3u].x, vertex_unnamed_225)));
				precise float vertex_unnamed_262 = mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[2u].x, vertex_unnamed_177))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[0u].x, vertex_unnamed_128))), vertex_input_0.x, vertex_unnamed_117)) + mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[3u].x, vertex_unnamed_226)));
				precise float vertex_unnamed_270 = sqrt(dot(float3(vertex_unnamed_260, vertex_unnamed_261, vertex_unnamed_262), float3(vertex_unnamed_260, vertex_unnamed_261, vertex_unnamed_262))) * vertex_uniform_buffer_3[1u].x;
				precise float vertex_unnamed_271 = (-0.0f) - vertex_unnamed_270;
				precise float vertex_unnamed_273 = vertex_unnamed_270 * vertex_unnamed_271;
				vertex_output_1 = exp2(vertex_unnamed_273);
				vertex_output_1.x = mad(vertex_input_2.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_2.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				precise float vertex_unnamed_299 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_300 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_301 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_302 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_333 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_299)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_334 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_300)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_335 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_301)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_336 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_302)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_344 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_345 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_346 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_347 = vertex_unnamed_334 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_333, vertex_unnamed_344)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_333, vertex_unnamed_345)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_333, vertex_unnamed_346)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_336, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_335, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_333, vertex_unnamed_347)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTexture_ST[0], _MainTexture_ST[1], _MainTexture_ST[2], _MainTexture_ST[3]);

				vertex_uniform_buffer_1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_2[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_2[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_2[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_3[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[1];
			Texture2D<float4> _MainTexture;
			SamplerState sampler_MainTexture;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float fragment_input_1;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float fragment_input_1 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				precise float fragment_unnamed_45 = _MainTexture.Sample(sampler_MainTexture, float2(fragment_input_1.x, fragment_input_1.y)).w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_45;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_62 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_64 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_65 = fragment_input_0.x + fragment_unnamed_59;
				precise float fragment_unnamed_66 = fragment_input_0.y + fragment_unnamed_62;
				precise float fragment_unnamed_67 = fragment_input_0.z + fragment_unnamed_64;
				fragment_output_0.x = mad(fragment_input_1, fragment_unnamed_65, fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, fragment_unnamed_66, fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, fragment_unnamed_67, fragment_uniform_buffer_0[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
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
