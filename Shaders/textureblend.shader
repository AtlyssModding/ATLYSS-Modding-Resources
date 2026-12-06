Shader "Unlit/Blend Textures"
{
	Properties
	{
		_Blend ("Blend", Range(0, 1)) = 0
		_Blend2 ("Blend2", Range(0, 1)) = 0
		_MainTex ("Texture 1", 2D) = "" {}
		_Texture2 ("Texture 2", 2D) = "" {}
		_Texture3 ("Texture 3", 2D) = "" {}
	}
	SubShader
	{
		Pass
		{
			Fog
			{
				Mode Off
			}
			GpuProgramID 57977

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
			float4 _Texture2_ST;
			float4 _Texture3_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float2 vertex_output_1;
			static float2 vertex_output_2;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float2 vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float2 vertex_output_2 : TEXCOORD2; // TEXCOORD_2
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = 0.0f;
				vertex_output_0.y = 0.0f;
				vertex_output_0.z = 0.0f;
				vertex_output_0.w = 1.0f;
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[3u].x, vertex_uniform_buffer_0[3u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[3u].y, vertex_uniform_buffer_0[3u].w);
				vertex_output_2.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_2.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_105 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_106 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_107 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_108 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_139 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_105)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_140 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_106)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_141 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_107)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_142 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_108)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_150 = vertex_unnamed_140 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_151 = vertex_unnamed_140 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_152 = vertex_unnamed_140 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_153 = vertex_unnamed_140 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_142, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_141, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_139, vertex_unnamed_150)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_142, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_141, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_139, vertex_unnamed_151)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_142, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_141, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_139, vertex_unnamed_152)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_142, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_141, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_139, vertex_unnamed_153)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[3] = float4(_Texture2_ST[0], _Texture2_ST[1], _Texture2_ST[2], _Texture2_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_Texture3_ST[0], _Texture3_ST[1], _Texture3_ST[2], _Texture3_ST[3]);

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
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_2 = vertex_output_2;
				return stage_output;
			}


			float _Blend;
			float _Blend2;

			static float4 fragment_uniform_buffer_0[6];
			Texture2D<float4> _MainTex;
			Texture2D<float4> _Texture2;
			Texture2D<float4> _Texture3;
			SamplerState sampler_MainTex;
			SamplerState sampler_Texture2;
			SamplerState sampler_Texture3;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float2 fragment_input_1;
			static float2 fragment_input_2;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float2 fragment_input_1 : TEXCOORD1; // TEXCOORD_1
				float2 fragment_input_2 : TEXCOORD2; // TEXCOORD_2
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float4 fragment_unnamed_49 = _Texture2.Sample(sampler_Texture2, float2(fragment_input_1.x, fragment_input_1.y));
				float4 fragment_unnamed_60 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				float fragment_unnamed_62 = fragment_unnamed_60.x;
				float fragment_unnamed_63 = fragment_unnamed_60.y;
				float fragment_unnamed_64 = fragment_unnamed_60.z;
				float fragment_unnamed_65 = fragment_unnamed_60.w;
				precise float fragment_unnamed_66 = (-0.0f) - fragment_unnamed_62;
				precise float fragment_unnamed_68 = (-0.0f) - fragment_unnamed_63;
				precise float fragment_unnamed_69 = (-0.0f) - fragment_unnamed_64;
				precise float fragment_unnamed_70 = (-0.0f) - fragment_unnamed_65;
				precise float fragment_unnamed_71 = fragment_unnamed_49.x + fragment_unnamed_66;
				precise float fragment_unnamed_72 = fragment_unnamed_49.y + fragment_unnamed_68;
				precise float fragment_unnamed_73 = fragment_unnamed_49.z + fragment_unnamed_69;
				precise float fragment_unnamed_74 = fragment_unnamed_49.w + fragment_unnamed_70;
				float fragment_unnamed_81 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_71, fragment_unnamed_62);
				float fragment_unnamed_82 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_72, fragment_unnamed_63);
				float fragment_unnamed_83 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_73, fragment_unnamed_64);
				float fragment_unnamed_84 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_74, fragment_unnamed_65);
				float4 fragment_unnamed_90 = _Texture3.Sample(sampler_Texture3, float2(fragment_input_2.x, fragment_input_2.y));
				precise float fragment_unnamed_96 = (-0.0f) - fragment_unnamed_81;
				precise float fragment_unnamed_97 = (-0.0f) - fragment_unnamed_82;
				precise float fragment_unnamed_98 = (-0.0f) - fragment_unnamed_83;
				precise float fragment_unnamed_99 = (-0.0f) - fragment_unnamed_84;
				precise float fragment_unnamed_100 = fragment_unnamed_96 + fragment_unnamed_90.x;
				precise float fragment_unnamed_101 = fragment_unnamed_97 + fragment_unnamed_90.y;
				precise float fragment_unnamed_102 = fragment_unnamed_98 + fragment_unnamed_90.z;
				precise float fragment_unnamed_103 = fragment_unnamed_99 + fragment_unnamed_90.w;
				fragment_output_0.x = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_100, fragment_unnamed_81);
				fragment_output_0.y = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_101, fragment_unnamed_82);
				fragment_output_0.z = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_102, fragment_unnamed_83);
				fragment_output_0.w = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_103, fragment_unnamed_84);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[5] = float4(_Blend, fragment_uniform_buffer_0[5][1], fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_0[5] = float4(fragment_uniform_buffer_0[5][0], _Blend2, fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_2 = stage_input.fragment_input_2;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float4 _Texture2_ST;
			float4 _Texture3_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 vertex_uniform_buffer_3[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float2 vertex_output_1;
			static float2 vertex_output_2;
			static float vertex_output_2;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float2 vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float2 vertex_output_2 : TEXCOORD2; // TEXCOORD_2
				float vertex_output_2 : TEXCOORD3; // TEXCOORD_3
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = 0.0f;
				vertex_output_0.y = 0.0f;
				vertex_output_0.z = 0.0f;
				vertex_output_0.w = 1.0f;
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[3u].x, vertex_uniform_buffer_0[3u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[3u].y, vertex_uniform_buffer_0[3u].w);
				precise float vertex_unnamed_95 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_96 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_97 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_136 = mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[1u].x, vertex_unnamed_95))) * vertex_input_0.y;
				precise float vertex_unnamed_137 = mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[1u].x, vertex_unnamed_96))) * vertex_input_0.y;
				precise float vertex_unnamed_138 = mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[1u].x, vertex_unnamed_97))) * vertex_input_0.y;
				precise float vertex_unnamed_147 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_148 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_149 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_196 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_245 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_246 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_247 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_281 = mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[2u].x, vertex_unnamed_196))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[0u].x, vertex_unnamed_147))), vertex_input_0.x, vertex_unnamed_136)) + mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[3u].x, vertex_unnamed_245)));
				precise float vertex_unnamed_282 = mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[2u].x, vertex_unnamed_197))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[0u].x, vertex_unnamed_148))), vertex_input_0.x, vertex_unnamed_137)) + mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[3u].x, vertex_unnamed_246)));
				precise float vertex_unnamed_283 = mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[2u].x, vertex_unnamed_198))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[0u].x, vertex_unnamed_149))), vertex_input_0.x, vertex_unnamed_138)) + mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[3u].x, vertex_unnamed_247)));
				vertex_output_2 = clamp(mad(sqrt(dot(float3(vertex_unnamed_281, vertex_unnamed_282, vertex_unnamed_283), float3(vertex_unnamed_281, vertex_unnamed_282, vertex_unnamed_283))), vertex_uniform_buffer_3[1u].z, vertex_uniform_buffer_3[1u].w), 0.0f, 1.0f);
				vertex_output_2.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_2.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_320 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_321 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_322 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_323 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_354 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_320)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_355 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_321)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_356 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_322)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_357 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_323)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_365 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_366 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_367 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_368 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_354, vertex_unnamed_365)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_354, vertex_unnamed_366)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_354, vertex_unnamed_367)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_354, vertex_unnamed_368)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[3] = float4(_Texture2_ST[0], _Texture2_ST[1], _Texture2_ST[2], _Texture2_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_Texture3_ST[0], _Texture3_ST[1], _Texture3_ST[2], _Texture3_ST[3]);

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
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_2 = vertex_output_2;
				stage_output.vertex_output_2 = vertex_output_2;
				return stage_output;
			}


			float _Blend;
			float _Blend2;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[6];
			static float4 fragment_uniform_buffer_1[1];
			Texture2D<float4> _MainTex;
			Texture2D<float4> _Texture2;
			Texture2D<float4> _Texture3;
			SamplerState sampler_MainTex;
			SamplerState sampler_Texture2;
			SamplerState sampler_Texture3;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float2 fragment_input_1;
			static float2 fragment_input_2;
			static float fragment_input_2;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float2 fragment_input_1 : TEXCOORD1; // TEXCOORD_1
				float2 fragment_input_2 : TEXCOORD2; // TEXCOORD_2
				float fragment_input_2 : TEXCOORD3; // TEXCOORD_3
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float4 fragment_unnamed_54 = _Texture2.Sample(sampler_Texture2, float2(fragment_input_1.x, fragment_input_1.y));
				float4 fragment_unnamed_65 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				float fragment_unnamed_67 = fragment_unnamed_65.x;
				float fragment_unnamed_68 = fragment_unnamed_65.y;
				float fragment_unnamed_69 = fragment_unnamed_65.z;
				float fragment_unnamed_70 = fragment_unnamed_65.w;
				precise float fragment_unnamed_71 = (-0.0f) - fragment_unnamed_67;
				precise float fragment_unnamed_73 = (-0.0f) - fragment_unnamed_68;
				precise float fragment_unnamed_74 = (-0.0f) - fragment_unnamed_69;
				precise float fragment_unnamed_75 = (-0.0f) - fragment_unnamed_70;
				precise float fragment_unnamed_76 = fragment_unnamed_54.x + fragment_unnamed_71;
				precise float fragment_unnamed_77 = fragment_unnamed_54.y + fragment_unnamed_73;
				precise float fragment_unnamed_78 = fragment_unnamed_54.z + fragment_unnamed_74;
				precise float fragment_unnamed_79 = fragment_unnamed_54.w + fragment_unnamed_75;
				float fragment_unnamed_86 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_76, fragment_unnamed_67);
				float fragment_unnamed_87 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_77, fragment_unnamed_68);
				float fragment_unnamed_88 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_78, fragment_unnamed_69);
				float fragment_unnamed_89 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_79, fragment_unnamed_70);
				float4 fragment_unnamed_95 = _Texture3.Sample(sampler_Texture3, float2(fragment_input_2.x, fragment_input_2.y));
				precise float fragment_unnamed_101 = (-0.0f) - fragment_unnamed_86;
				precise float fragment_unnamed_102 = (-0.0f) - fragment_unnamed_87;
				precise float fragment_unnamed_103 = (-0.0f) - fragment_unnamed_88;
				precise float fragment_unnamed_104 = (-0.0f) - fragment_unnamed_89;
				precise float fragment_unnamed_105 = fragment_unnamed_101 + fragment_unnamed_95.x;
				precise float fragment_unnamed_106 = fragment_unnamed_102 + fragment_unnamed_95.y;
				precise float fragment_unnamed_107 = fragment_unnamed_103 + fragment_unnamed_95.z;
				precise float fragment_unnamed_108 = fragment_unnamed_104 + fragment_unnamed_95.w;
				precise float fragment_unnamed_119 = (-0.0f) - fragment_uniform_buffer_1[0u].x;
				precise float fragment_unnamed_121 = (-0.0f) - fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_123 = (-0.0f) - fragment_uniform_buffer_1[0u].z;
				precise float fragment_unnamed_124 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_105, fragment_unnamed_86) + fragment_unnamed_119;
				precise float fragment_unnamed_125 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_106, fragment_unnamed_87) + fragment_unnamed_121;
				precise float fragment_unnamed_126 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_107, fragment_unnamed_88) + fragment_unnamed_123;
				fragment_output_0.w = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_108, fragment_unnamed_89);
				fragment_output_0.x = mad(fragment_input_2, fragment_unnamed_124, fragment_uniform_buffer_1[0u].x);
				fragment_output_0.y = mad(fragment_input_2, fragment_unnamed_125, fragment_uniform_buffer_1[0u].y);
				fragment_output_0.z = mad(fragment_input_2, fragment_unnamed_126, fragment_uniform_buffer_1[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[5] = float4(_Blend, fragment_uniform_buffer_0[5][1], fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_0[5] = float4(fragment_uniform_buffer_0[5][0], _Blend2, fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_1[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_2 = stage_input.fragment_input_2;
				fragment_input_2 = stage_input.fragment_input_2;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_EXP) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float4 _Texture2_ST;
			float4 _Texture3_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 vertex_uniform_buffer_3[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float2 vertex_output_1;
			static float2 vertex_output_2;
			static float vertex_output_2;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float2 vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float2 vertex_output_2 : TEXCOORD2; // TEXCOORD_2
				float vertex_output_2 : TEXCOORD3; // TEXCOORD_3
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = 0.0f;
				vertex_output_0.y = 0.0f;
				vertex_output_0.z = 0.0f;
				vertex_output_0.w = 1.0f;
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[3u].x, vertex_uniform_buffer_0[3u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[3u].y, vertex_uniform_buffer_0[3u].w);
				precise float vertex_unnamed_95 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_96 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_97 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_136 = mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[1u].x, vertex_unnamed_95))) * vertex_input_0.y;
				precise float vertex_unnamed_137 = mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[1u].x, vertex_unnamed_96))) * vertex_input_0.y;
				precise float vertex_unnamed_138 = mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[1u].x, vertex_unnamed_97))) * vertex_input_0.y;
				precise float vertex_unnamed_147 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_148 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_149 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_196 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_245 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_246 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_247 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_281 = mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[2u].x, vertex_unnamed_196))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[0u].x, vertex_unnamed_147))), vertex_input_0.x, vertex_unnamed_136)) + mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[3u].x, vertex_unnamed_245)));
				precise float vertex_unnamed_282 = mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[2u].x, vertex_unnamed_197))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[0u].x, vertex_unnamed_148))), vertex_input_0.x, vertex_unnamed_137)) + mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[3u].x, vertex_unnamed_246)));
				precise float vertex_unnamed_283 = mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[2u].x, vertex_unnamed_198))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[0u].x, vertex_unnamed_149))), vertex_input_0.x, vertex_unnamed_138)) + mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[3u].x, vertex_unnamed_247)));
				precise float vertex_unnamed_291 = sqrt(dot(float3(vertex_unnamed_281, vertex_unnamed_282, vertex_unnamed_283), float3(vertex_unnamed_281, vertex_unnamed_282, vertex_unnamed_283))) * vertex_uniform_buffer_3[1u].y;
				precise float vertex_unnamed_292 = (-0.0f) - vertex_unnamed_291;
				vertex_output_2 = min(exp2(vertex_unnamed_292), 1.0f);
				vertex_output_2.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_2.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_320 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_321 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_322 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_323 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_354 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_320)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_355 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_321)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_356 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_322)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_357 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_323)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_365 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_366 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_367 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_368 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_354, vertex_unnamed_365)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_354, vertex_unnamed_366)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_354, vertex_unnamed_367)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_354, vertex_unnamed_368)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[3] = float4(_Texture2_ST[0], _Texture2_ST[1], _Texture2_ST[2], _Texture2_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_Texture3_ST[0], _Texture3_ST[1], _Texture3_ST[2], _Texture3_ST[3]);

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
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_2 = vertex_output_2;
				stage_output.vertex_output_2 = vertex_output_2;
				return stage_output;
			}


			float _Blend;
			float _Blend2;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[6];
			static float4 fragment_uniform_buffer_1[1];
			Texture2D<float4> _MainTex;
			Texture2D<float4> _Texture2;
			Texture2D<float4> _Texture3;
			SamplerState sampler_MainTex;
			SamplerState sampler_Texture2;
			SamplerState sampler_Texture3;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float2 fragment_input_1;
			static float2 fragment_input_2;
			static float fragment_input_2;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float2 fragment_input_1 : TEXCOORD1; // TEXCOORD_1
				float2 fragment_input_2 : TEXCOORD2; // TEXCOORD_2
				float fragment_input_2 : TEXCOORD3; // TEXCOORD_3
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float4 fragment_unnamed_54 = _Texture2.Sample(sampler_Texture2, float2(fragment_input_1.x, fragment_input_1.y));
				float4 fragment_unnamed_65 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				float fragment_unnamed_67 = fragment_unnamed_65.x;
				float fragment_unnamed_68 = fragment_unnamed_65.y;
				float fragment_unnamed_69 = fragment_unnamed_65.z;
				float fragment_unnamed_70 = fragment_unnamed_65.w;
				precise float fragment_unnamed_71 = (-0.0f) - fragment_unnamed_67;
				precise float fragment_unnamed_73 = (-0.0f) - fragment_unnamed_68;
				precise float fragment_unnamed_74 = (-0.0f) - fragment_unnamed_69;
				precise float fragment_unnamed_75 = (-0.0f) - fragment_unnamed_70;
				precise float fragment_unnamed_76 = fragment_unnamed_54.x + fragment_unnamed_71;
				precise float fragment_unnamed_77 = fragment_unnamed_54.y + fragment_unnamed_73;
				precise float fragment_unnamed_78 = fragment_unnamed_54.z + fragment_unnamed_74;
				precise float fragment_unnamed_79 = fragment_unnamed_54.w + fragment_unnamed_75;
				float fragment_unnamed_86 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_76, fragment_unnamed_67);
				float fragment_unnamed_87 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_77, fragment_unnamed_68);
				float fragment_unnamed_88 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_78, fragment_unnamed_69);
				float fragment_unnamed_89 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_79, fragment_unnamed_70);
				float4 fragment_unnamed_95 = _Texture3.Sample(sampler_Texture3, float2(fragment_input_2.x, fragment_input_2.y));
				precise float fragment_unnamed_101 = (-0.0f) - fragment_unnamed_86;
				precise float fragment_unnamed_102 = (-0.0f) - fragment_unnamed_87;
				precise float fragment_unnamed_103 = (-0.0f) - fragment_unnamed_88;
				precise float fragment_unnamed_104 = (-0.0f) - fragment_unnamed_89;
				precise float fragment_unnamed_105 = fragment_unnamed_101 + fragment_unnamed_95.x;
				precise float fragment_unnamed_106 = fragment_unnamed_102 + fragment_unnamed_95.y;
				precise float fragment_unnamed_107 = fragment_unnamed_103 + fragment_unnamed_95.z;
				precise float fragment_unnamed_108 = fragment_unnamed_104 + fragment_unnamed_95.w;
				precise float fragment_unnamed_119 = (-0.0f) - fragment_uniform_buffer_1[0u].x;
				precise float fragment_unnamed_121 = (-0.0f) - fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_123 = (-0.0f) - fragment_uniform_buffer_1[0u].z;
				precise float fragment_unnamed_124 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_105, fragment_unnamed_86) + fragment_unnamed_119;
				precise float fragment_unnamed_125 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_106, fragment_unnamed_87) + fragment_unnamed_121;
				precise float fragment_unnamed_126 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_107, fragment_unnamed_88) + fragment_unnamed_123;
				fragment_output_0.w = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_108, fragment_unnamed_89);
				fragment_output_0.x = mad(fragment_input_2, fragment_unnamed_124, fragment_uniform_buffer_1[0u].x);
				fragment_output_0.y = mad(fragment_input_2, fragment_unnamed_125, fragment_uniform_buffer_1[0u].y);
				fragment_output_0.z = mad(fragment_input_2, fragment_unnamed_126, fragment_uniform_buffer_1[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[5] = float4(_Blend, fragment_uniform_buffer_0[5][1], fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_0[5] = float4(fragment_uniform_buffer_0[5][0], _Blend2, fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_1[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_2 = stage_input.fragment_input_2;
				fragment_input_2 = stage_input.fragment_input_2;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}

			#endif // defined(FOG_EXP) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)


			#if defined(FOG_EXP2) && !defined(FOG_LINEAR) && !defined(FOG_EXP)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _MainTex_ST;
			float4 _Texture2_ST;
			float4 _Texture3_ST;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 vertex_uniform_buffer_3[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float2 vertex_output_1;
			static float2 vertex_output_2;
			static float vertex_output_2;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float2 vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float2 vertex_output_2 : TEXCOORD2; // TEXCOORD_2
				float vertex_output_2 : TEXCOORD3; // TEXCOORD_3
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				vertex_output_0.x = 0.0f;
				vertex_output_0.y = 0.0f;
				vertex_output_0.z = 0.0f;
				vertex_output_0.w = 1.0f;
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[2u].x, vertex_uniform_buffer_0[2u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[2u].y, vertex_uniform_buffer_0[2u].w);
				vertex_output_1.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[3u].x, vertex_uniform_buffer_0[3u].z);
				vertex_output_1.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[3u].y, vertex_uniform_buffer_0[3u].w);
				precise float vertex_unnamed_95 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_96 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_97 = vertex_uniform_buffer_1[1u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_136 = mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[1u].x, vertex_unnamed_95))) * vertex_input_0.y;
				precise float vertex_unnamed_137 = mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[1u].x, vertex_unnamed_96))) * vertex_input_0.y;
				precise float vertex_unnamed_138 = mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[1u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[1u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[1u].x, vertex_unnamed_97))) * vertex_input_0.y;
				precise float vertex_unnamed_147 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_148 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_149 = vertex_uniform_buffer_1[0u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_196 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_1[2u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_245 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].x;
				precise float vertex_unnamed_246 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].y;
				precise float vertex_unnamed_247 = vertex_uniform_buffer_1[3u].y * vertex_uniform_buffer_2[10u].z;
				precise float vertex_unnamed_281 = mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[2u].x, vertex_unnamed_196))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[0u].x, vertex_unnamed_147))), vertex_input_0.x, vertex_unnamed_136)) + mad(vertex_uniform_buffer_2[12u].x, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].x, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].x, vertex_uniform_buffer_1[3u].x, vertex_unnamed_245)));
				precise float vertex_unnamed_282 = mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[2u].x, vertex_unnamed_197))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[0u].x, vertex_unnamed_148))), vertex_input_0.x, vertex_unnamed_137)) + mad(vertex_uniform_buffer_2[12u].y, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].y, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].y, vertex_uniform_buffer_1[3u].x, vertex_unnamed_246)));
				precise float vertex_unnamed_283 = mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[2u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[2u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[2u].x, vertex_unnamed_198))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[0u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[0u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[0u].x, vertex_unnamed_149))), vertex_input_0.x, vertex_unnamed_138)) + mad(vertex_uniform_buffer_2[12u].z, vertex_uniform_buffer_1[3u].w, mad(vertex_uniform_buffer_2[11u].z, vertex_uniform_buffer_1[3u].z, mad(vertex_uniform_buffer_2[9u].z, vertex_uniform_buffer_1[3u].x, vertex_unnamed_247)));
				precise float vertex_unnamed_291 = sqrt(dot(float3(vertex_unnamed_281, vertex_unnamed_282, vertex_unnamed_283), float3(vertex_unnamed_281, vertex_unnamed_282, vertex_unnamed_283))) * vertex_uniform_buffer_3[1u].x;
				precise float vertex_unnamed_292 = (-0.0f) - vertex_unnamed_291;
				precise float vertex_unnamed_294 = vertex_unnamed_291 * vertex_unnamed_292;
				vertex_output_2 = exp2(vertex_unnamed_294);
				vertex_output_2.x = mad(vertex_input_1.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_2.y = mad(vertex_input_1.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_320 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_321 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_322 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_323 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_354 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_320)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_355 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_321)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_356 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_322)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_357 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_323)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_365 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_366 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_367 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_368 = vertex_unnamed_355 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_354, vertex_unnamed_365)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_354, vertex_unnamed_366)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_354, vertex_unnamed_367)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_357, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_356, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_354, vertex_unnamed_368)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_0[3] = float4(_Texture2_ST[0], _Texture2_ST[1], _Texture2_ST[2], _Texture2_ST[3]);

				vertex_uniform_buffer_0[4] = float4(_Texture3_ST[0], _Texture3_ST[1], _Texture3_ST[2], _Texture3_ST[3]);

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
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_1 = vertex_output_1;
				stage_output.vertex_output_2 = vertex_output_2;
				stage_output.vertex_output_2 = vertex_output_2;
				return stage_output;
			}


			float _Blend;
			float _Blend2;
			float4 unity_FogColor;

			static float4 fragment_uniform_buffer_0[6];
			static float4 fragment_uniform_buffer_1[1];
			Texture2D<float4> _MainTex;
			Texture2D<float4> _Texture2;
			Texture2D<float4> _Texture3;
			SamplerState sampler_MainTex;
			SamplerState sampler_Texture2;
			SamplerState sampler_Texture3;

			static float4 fragment_input_0;
			static float2 fragment_input_1;
			static float2 fragment_input_1;
			static float2 fragment_input_2;
			static float fragment_input_2;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : COLOR; // COLOR
				float2 fragment_input_1 : TEXCOORD; // TEXCOORD
				float2 fragment_input_1 : TEXCOORD1; // TEXCOORD_1
				float2 fragment_input_2 : TEXCOORD2; // TEXCOORD_2
				float fragment_input_2 : TEXCOORD3; // TEXCOORD_3
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				float4 fragment_unnamed_54 = _Texture2.Sample(sampler_Texture2, float2(fragment_input_1.x, fragment_input_1.y));
				float4 fragment_unnamed_65 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				float fragment_unnamed_67 = fragment_unnamed_65.x;
				float fragment_unnamed_68 = fragment_unnamed_65.y;
				float fragment_unnamed_69 = fragment_unnamed_65.z;
				float fragment_unnamed_70 = fragment_unnamed_65.w;
				precise float fragment_unnamed_71 = (-0.0f) - fragment_unnamed_67;
				precise float fragment_unnamed_73 = (-0.0f) - fragment_unnamed_68;
				precise float fragment_unnamed_74 = (-0.0f) - fragment_unnamed_69;
				precise float fragment_unnamed_75 = (-0.0f) - fragment_unnamed_70;
				precise float fragment_unnamed_76 = fragment_unnamed_54.x + fragment_unnamed_71;
				precise float fragment_unnamed_77 = fragment_unnamed_54.y + fragment_unnamed_73;
				precise float fragment_unnamed_78 = fragment_unnamed_54.z + fragment_unnamed_74;
				precise float fragment_unnamed_79 = fragment_unnamed_54.w + fragment_unnamed_75;
				float fragment_unnamed_86 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_76, fragment_unnamed_67);
				float fragment_unnamed_87 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_77, fragment_unnamed_68);
				float fragment_unnamed_88 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_78, fragment_unnamed_69);
				float fragment_unnamed_89 = mad(fragment_uniform_buffer_0[5u].x, fragment_unnamed_79, fragment_unnamed_70);
				float4 fragment_unnamed_95 = _Texture3.Sample(sampler_Texture3, float2(fragment_input_2.x, fragment_input_2.y));
				precise float fragment_unnamed_101 = (-0.0f) - fragment_unnamed_86;
				precise float fragment_unnamed_102 = (-0.0f) - fragment_unnamed_87;
				precise float fragment_unnamed_103 = (-0.0f) - fragment_unnamed_88;
				precise float fragment_unnamed_104 = (-0.0f) - fragment_unnamed_89;
				precise float fragment_unnamed_105 = fragment_unnamed_101 + fragment_unnamed_95.x;
				precise float fragment_unnamed_106 = fragment_unnamed_102 + fragment_unnamed_95.y;
				precise float fragment_unnamed_107 = fragment_unnamed_103 + fragment_unnamed_95.z;
				precise float fragment_unnamed_108 = fragment_unnamed_104 + fragment_unnamed_95.w;
				precise float fragment_unnamed_119 = (-0.0f) - fragment_uniform_buffer_1[0u].x;
				precise float fragment_unnamed_121 = (-0.0f) - fragment_uniform_buffer_1[0u].y;
				precise float fragment_unnamed_123 = (-0.0f) - fragment_uniform_buffer_1[0u].z;
				precise float fragment_unnamed_124 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_105, fragment_unnamed_86) + fragment_unnamed_119;
				precise float fragment_unnamed_125 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_106, fragment_unnamed_87) + fragment_unnamed_121;
				precise float fragment_unnamed_126 = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_107, fragment_unnamed_88) + fragment_unnamed_123;
				fragment_output_0.w = mad(fragment_uniform_buffer_0[5u].y, fragment_unnamed_108, fragment_unnamed_89);
				fragment_output_0.x = mad(fragment_input_2, fragment_unnamed_124, fragment_uniform_buffer_1[0u].x);
				fragment_output_0.y = mad(fragment_input_2, fragment_unnamed_125, fragment_uniform_buffer_1[0u].y);
				fragment_output_0.z = mad(fragment_input_2, fragment_unnamed_126, fragment_uniform_buffer_1[0u].z);
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[5] = float4(_Blend, fragment_uniform_buffer_0[5][1], fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_0[5] = float4(fragment_uniform_buffer_0[5][0], _Blend2, fragment_uniform_buffer_0[5][2], fragment_uniform_buffer_0[5][3]);

				fragment_uniform_buffer_1[0] = float4(unity_FogColor[0], unity_FogColor[1], unity_FogColor[2], unity_FogColor[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_1 = stage_input.fragment_input_1;
				fragment_input_2 = stage_input.fragment_input_2;
				fragment_input_2 = stage_input.fragment_input_2;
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
