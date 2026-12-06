Shader "Custom/VertexLitBlendedWithZ"
{
	Properties
	{
		_EmisColor ("Emissive Color", Color) = (0.2,0.2,0.2,0)
		_MainTex ("Particle Texture", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR" = "true" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
		Pass
		{
			Tags { "IGNOREPROJECTOR" = "true" "LIGHTMODE" = "Vertex" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
			Blend SrcAlpha OneMinusSrcAlpha
			Cull Off
			Fog
			{
				Mode Off
			}
			GpuProgramID 1514

			HLSLPROGRAM

			// https://docs.unity3d.com/Manual/SL-PragmaDirectives.html
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma shader_feature FOG_EXP
			#pragma shader_feature FOG_EXP2
			#pragma shader_feature FOG_LINEAR
			#pragma shader_feature POINT
			#pragma shader_feature SPOT


			#if !defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightColor[8];
			float4 unity_LightPosition[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4 glstate_lightmodel_ambient;
			float4x4 unity_MatrixInvV;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[23];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_52 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_53 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_54 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_101 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_102 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_103 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_146 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_147 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_148 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				float vertex_unnamed_191 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_52))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_53))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_54)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_200 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_101))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_102))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_103)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_209 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_146))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_147))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_148)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_215 = rsqrt(dot(float3(vertex_unnamed_191, vertex_unnamed_200, vertex_unnamed_209), float3(vertex_unnamed_191, vertex_unnamed_200, vertex_unnamed_209)));
				precise float vertex_unnamed_216 = vertex_unnamed_215 * vertex_unnamed_191;
				precise float vertex_unnamed_217 = vertex_unnamed_215 * vertex_unnamed_200;
				precise float vertex_unnamed_218 = vertex_unnamed_215 * vertex_unnamed_209;
				float vertex_unnamed_238 = asfloat(0u);
				float vertex_unnamed_239;
				float vertex_unnamed_241;
				float vertex_unnamed_243;
				vertex_unnamed_239 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				vertex_unnamed_241 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_243 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				precise float vertex_unnamed_240;
				precise float vertex_unnamed_242;
				precise float vertex_unnamed_244;
				float vertex_unnamed_389;
				precise float vertex_unnamed_396;
				precise float vertex_unnamed_397;
				precise float vertex_unnamed_398;
				uint vertex_unnamed_400;
				precise float vertex_unnamed_406;
				precise float vertex_unnamed_407;
				precise float vertex_unnamed_408;
				precise float vertex_unnamed_409;
				precise float vertex_unnamed_411;
				precise float vertex_unnamed_412;
				for (float vertex_unnamed_245 = vertex_unnamed_238; !(int(asuint(vertex_unnamed_245)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_389 = max(dot(float3(vertex_unnamed_216, vertex_unnamed_217, vertex_unnamed_218), float3(vertex_uniform_buffer_1[asuint(vertex_unnamed_245) + 15u].xyz)), 0.0f), vertex_unnamed_396 = vertex_unnamed_389 * vertex_input_2.x, vertex_unnamed_397 = vertex_unnamed_389 * vertex_input_2.y, vertex_unnamed_398 = vertex_unnamed_389 * vertex_input_2.z, vertex_unnamed_400 = asuint(vertex_unnamed_245) + 7u, vertex_unnamed_406 = vertex_unnamed_396 * vertex_uniform_buffer_1[vertex_unnamed_400].x, vertex_unnamed_407 = vertex_unnamed_397 * vertex_uniform_buffer_1[vertex_unnamed_400].y, vertex_unnamed_408 = vertex_unnamed_398 * vertex_uniform_buffer_1[vertex_unnamed_400].z, vertex_unnamed_409 = vertex_unnamed_406 * 0.5f, vertex_unnamed_411 = vertex_unnamed_407 * 0.5f, vertex_unnamed_412 = vertex_unnamed_408 * 0.5f, vertex_unnamed_240 = vertex_unnamed_239 + min(vertex_unnamed_409, 1.0f), vertex_unnamed_242 = vertex_unnamed_241 + min(vertex_unnamed_411, 1.0f), vertex_unnamed_244 = vertex_unnamed_243 + min(vertex_unnamed_412, 1.0f), vertex_unnamed_239 = vertex_unnamed_240, vertex_unnamed_241 = vertex_unnamed_242, vertex_unnamed_243 = vertex_unnamed_244, vertex_unnamed_245 = asfloat(asuint(vertex_unnamed_245) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_239, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_241, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_243, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_293 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_294 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_295 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_296 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_327 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_293)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_328 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_294)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_329 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_295)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_330 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_296)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_338 = vertex_unnamed_328 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_339 = vertex_unnamed_328 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_340 = vertex_unnamed_328 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_341 = vertex_unnamed_328 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_330, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_329, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_327, vertex_unnamed_338)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_330, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_329, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_327, vertex_unnamed_339)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_330, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_329, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_327, vertex_unnamed_340)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_330, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_329, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_327, vertex_unnamed_341)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[7] = float4(unity_LightColor[0][0], unity_LightColor[0][1], unity_LightColor[0][2], unity_LightColor[0][3]);
				vertex_uniform_buffer_1[8] = float4(unity_LightColor[1][0], unity_LightColor[1][1], unity_LightColor[1][2], unity_LightColor[1][3]);
				vertex_uniform_buffer_1[9] = float4(unity_LightColor[2][0], unity_LightColor[2][1], unity_LightColor[2][2], unity_LightColor[2][3]);
				vertex_uniform_buffer_1[10] = float4(unity_LightColor[3][0], unity_LightColor[3][1], unity_LightColor[3][2], unity_LightColor[3][3]);
				vertex_uniform_buffer_1[11] = float4(unity_LightColor[4][0], unity_LightColor[4][1], unity_LightColor[4][2], unity_LightColor[4][3]);
				vertex_uniform_buffer_1[12] = float4(unity_LightColor[5][0], unity_LightColor[5][1], unity_LightColor[5][2], unity_LightColor[5][3]);
				vertex_uniform_buffer_1[13] = float4(unity_LightColor[6][0], unity_LightColor[6][1], unity_LightColor[6][2], unity_LightColor[6][3]);
				vertex_uniform_buffer_1[14] = float4(unity_LightColor[7][0], unity_LightColor[7][1], unity_LightColor[7][2], unity_LightColor[7][3]);

				vertex_uniform_buffer_1[15] = float4(unity_LightPosition[0][0], unity_LightPosition[0][1], unity_LightPosition[0][2], unity_LightPosition[0][3]);
				vertex_uniform_buffer_1[16] = float4(unity_LightPosition[1][0], unity_LightPosition[1][1], unity_LightPosition[1][2], unity_LightPosition[1][3]);
				vertex_uniform_buffer_1[17] = float4(unity_LightPosition[2][0], unity_LightPosition[2][1], unity_LightPosition[2][2], unity_LightPosition[2][3]);
				vertex_uniform_buffer_1[18] = float4(unity_LightPosition[3][0], unity_LightPosition[3][1], unity_LightPosition[3][2], unity_LightPosition[3][3]);
				vertex_uniform_buffer_1[19] = float4(unity_LightPosition[4][0], unity_LightPosition[4][1], unity_LightPosition[4][2], unity_LightPosition[4][3]);
				vertex_uniform_buffer_1[20] = float4(unity_LightPosition[5][0], unity_LightPosition[5][1], unity_LightPosition[5][2], unity_LightPosition[5][3]);
				vertex_uniform_buffer_1[21] = float4(unity_LightPosition[6][0], unity_LightPosition[6][1], unity_LightPosition[6][2], unity_LightPosition[6][3]);
				vertex_uniform_buffer_1[22] = float4(unity_LightPosition[7][0], unity_LightPosition[7][1], unity_LightPosition[7][2], unity_LightPosition[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[0] = float4(glstate_lightmodel_ambient[0], glstate_lightmodel_ambient[1], glstate_lightmodel_ambient[2], glstate_lightmodel_ambient[3]);

				vertex_uniform_buffer_3[13] = float4(unity_MatrixInvV[0][0], unity_MatrixInvV[1][0], unity_MatrixInvV[2][0], unity_MatrixInvV[3][0]);
				vertex_uniform_buffer_3[14] = float4(unity_MatrixInvV[0][1], unity_MatrixInvV[1][1], unity_MatrixInvV[2][1], unity_MatrixInvV[3][1]);
				vertex_uniform_buffer_3[15] = float4(unity_MatrixInvV[0][2], unity_MatrixInvV[1][2], unity_MatrixInvV[2][2], unity_MatrixInvV[3][2]);
				vertex_uniform_buffer_3[16] = float4(unity_MatrixInvV[0][3], unity_MatrixInvV[1][3], unity_MatrixInvV[2][3], unity_MatrixInvV[3][3]);

				vertex_uniform_buffer_3[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_3[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_3[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_3[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_34 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_50 = fragment_unnamed_34.x * fragment_input_0.x;
				precise float fragment_unnamed_51 = fragment_unnamed_34.y * fragment_input_0.y;
				precise float fragment_unnamed_52 = fragment_unnamed_34.z * fragment_input_0.z;
				precise float fragment_unnamed_53 = fragment_unnamed_34.w * fragment_input_0.w;
				fragment_output_0.x = fragment_unnamed_50;
				fragment_output_0.y = fragment_unnamed_51;
				fragment_output_0.z = fragment_unnamed_52;
				fragment_output_0.w = fragment_unnamed_53;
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

			#endif // !defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[31];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_52 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_53 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_54 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_101 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_102 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_103 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_146 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_147 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_148 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_191 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_192 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_193 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_236 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_237 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_238 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_284 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_285 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_286 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_329 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_330 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_331 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_368 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_101))) * vertex_input_0.y;
				precise float vertex_unnamed_369 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_102))) * vertex_input_0.y;
				precise float vertex_unnamed_370 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_103))) * vertex_input_0.y;
				precise float vertex_unnamed_381 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_191))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_146))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_52))), vertex_input_0.x, vertex_unnamed_368));
				precise float vertex_unnamed_382 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_192))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_147))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_53))), vertex_input_0.x, vertex_unnamed_369));
				precise float vertex_unnamed_383 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_193))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_148))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_54))), vertex_input_0.x, vertex_unnamed_370));
				float vertex_unnamed_390 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_236))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_237))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_238)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_399 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_284))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_285))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_286)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_408 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_329))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_330))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_331)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = rsqrt(dot(float3(vertex_unnamed_390, vertex_unnamed_399, vertex_unnamed_408), float3(vertex_unnamed_390, vertex_unnamed_399, vertex_unnamed_408)));
				precise float vertex_unnamed_415 = vertex_unnamed_414 * vertex_unnamed_390;
				precise float vertex_unnamed_416 = vertex_unnamed_414 * vertex_unnamed_399;
				precise float vertex_unnamed_417 = vertex_unnamed_414 * vertex_unnamed_408;
				float vertex_unnamed_437 = asfloat(0u);
				float vertex_unnamed_438;
				float vertex_unnamed_440;
				float vertex_unnamed_442;
				vertex_unnamed_438 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_440 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_442 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_439;
				precise float vertex_unnamed_441;
				precise float vertex_unnamed_443;
				precise float vertex_unnamed_577;
				precise float vertex_unnamed_579;
				precise float vertex_unnamed_580;
				uint vertex_unnamed_582;
				uint vertex_unnamed_587;
				float vertex_unnamed_593;
				float vertex_unnamed_594;
				float vertex_unnamed_595;
				float vertex_unnamed_596;
				precise float vertex_unnamed_606;
				float vertex_unnamed_625;
				precise float vertex_unnamed_626;
				precise float vertex_unnamed_627;
				precise float vertex_unnamed_628;
				precise float vertex_unnamed_629;
				float vertex_unnamed_634;
				float vertex_unnamed_638;
				precise float vertex_unnamed_645;
				precise float vertex_unnamed_646;
				precise float vertex_unnamed_647;
				uint vertex_unnamed_649;
				precise float vertex_unnamed_655;
				precise float vertex_unnamed_656;
				precise float vertex_unnamed_657;
				precise float vertex_unnamed_658;
				precise float vertex_unnamed_659;
				precise float vertex_unnamed_660;
				for (float vertex_unnamed_444 = vertex_unnamed_437; !(int(asuint(vertex_unnamed_444)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_577 = (-0.0f) - vertex_unnamed_381, vertex_unnamed_579 = (-0.0f) - vertex_unnamed_382, vertex_unnamed_580 = (-0.0f) - vertex_unnamed_383, vertex_unnamed_582 = asuint(vertex_unnamed_444) + 15u, vertex_unnamed_587 = asuint(vertex_unnamed_444) + 15u, vertex_unnamed_593 = mad(vertex_unnamed_577, vertex_uniform_buffer_1[vertex_unnamed_582].w, vertex_uniform_buffer_1[vertex_unnamed_587].x), vertex_unnamed_594 = mad(vertex_unnamed_579, vertex_uniform_buffer_1[vertex_unnamed_582].w, vertex_uniform_buffer_1[vertex_unnamed_587].y), vertex_unnamed_595 = mad(vertex_unnamed_580, vertex_uniform_buffer_1[vertex_unnamed_582].w, vertex_uniform_buffer_1[vertex_unnamed_587].z), vertex_unnamed_596 = dot(float3(vertex_unnamed_593, vertex_unnamed_594, vertex_unnamed_595), float3(vertex_unnamed_593, vertex_unnamed_594, vertex_unnamed_595)), vertex_unnamed_606 = 1.0f / mad(vertex_uniform_buffer_1[asuint(vertex_unnamed_444) + 23u].z, vertex_unnamed_596, 1.0f), vertex_unnamed_625 = rsqrt(max(vertex_unnamed_596, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_626 = vertex_unnamed_625 * vertex_unnamed_593, vertex_unnamed_627 = vertex_unnamed_625 * vertex_unnamed_594, vertex_unnamed_628 = vertex_unnamed_625 * vertex_unnamed_595, vertex_unnamed_629 = vertex_unnamed_606 * 0.5f, vertex_unnamed_634 = asfloat(((((0.0f != vertex_uniform_buffer_1[asuint(vertex_unnamed_444) + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[asuint(vertex_unnamed_444) + 23u].w < vertex_unnamed_596) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_629)), vertex_unnamed_638 = max(dot(float3(vertex_unnamed_415, vertex_unnamed_416, vertex_unnamed_417), float3(vertex_unnamed_626, vertex_unnamed_627, vertex_unnamed_628)), 0.0f), vertex_unnamed_645 = vertex_unnamed_638 * vertex_input_2.x, vertex_unnamed_646 = vertex_unnamed_638 * vertex_input_2.y, vertex_unnamed_647 = vertex_unnamed_638 * vertex_input_2.z, vertex_unnamed_649 = asuint(vertex_unnamed_444) + 7u, vertex_unnamed_655 = vertex_unnamed_645 * vertex_uniform_buffer_1[vertex_unnamed_649].x, vertex_unnamed_656 = vertex_unnamed_646 * vertex_uniform_buffer_1[vertex_unnamed_649].y, vertex_unnamed_657 = vertex_unnamed_647 * vertex_uniform_buffer_1[vertex_unnamed_649].z, vertex_unnamed_658 = vertex_unnamed_634 * vertex_unnamed_655, vertex_unnamed_659 = vertex_unnamed_634 * vertex_unnamed_656, vertex_unnamed_660 = vertex_unnamed_634 * vertex_unnamed_657, vertex_unnamed_443 = vertex_unnamed_442 + min(vertex_unnamed_658, 1.0f), vertex_unnamed_441 = vertex_unnamed_440 + min(vertex_unnamed_659, 1.0f), vertex_unnamed_439 = vertex_unnamed_438 + min(vertex_unnamed_660, 1.0f), vertex_unnamed_438 = vertex_unnamed_439, vertex_unnamed_440 = vertex_unnamed_441, vertex_unnamed_442 = vertex_unnamed_443, vertex_unnamed_444 = asfloat(asuint(vertex_unnamed_444) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_442, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_440, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_438, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_491 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_492 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_493 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_494 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_525 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_491)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_526 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_492)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_527 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_493)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_528 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_494)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_536 = vertex_unnamed_526 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_537 = vertex_unnamed_526 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_538 = vertex_unnamed_526 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_539 = vertex_unnamed_526 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_528, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_527, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_525, vertex_unnamed_536)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_528, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_527, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_525, vertex_unnamed_537)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_528, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_527, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_525, vertex_unnamed_538)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_528, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_527, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_525, vertex_unnamed_539)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_34 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_50 = fragment_unnamed_34.x * fragment_input_0.x;
				precise float fragment_unnamed_51 = fragment_unnamed_34.y * fragment_input_0.y;
				precise float fragment_unnamed_52 = fragment_unnamed_34.z * fragment_input_0.z;
				precise float fragment_unnamed_53 = fragment_unnamed_34.w * fragment_input_0.w;
				fragment_output_0.x = fragment_unnamed_50;
				fragment_output_0.y = fragment_unnamed_51;
				fragment_output_0.z = fragment_unnamed_52;
				fragment_output_0.w = fragment_unnamed_53;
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

			#endif // defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(SPOT) && !defined(POINT) && !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4 unity_SpotDirection[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[39];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : COLOR; // COLOR
				float2 vertex_output_1 : TEXCOORD; // TEXCOORD
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_52 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_53 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_54 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_101 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_102 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_103 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_146 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_147 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_148 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_191 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_192 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_193 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_236 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_237 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_238 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_284 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_285 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_286 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_329 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_330 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_331 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_368 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_101))) * vertex_input_0.y;
				precise float vertex_unnamed_369 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_102))) * vertex_input_0.y;
				precise float vertex_unnamed_370 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_103))) * vertex_input_0.y;
				precise float vertex_unnamed_381 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_191))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_146))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_52))), vertex_input_0.x, vertex_unnamed_368));
				precise float vertex_unnamed_382 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_192))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_147))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_53))), vertex_input_0.x, vertex_unnamed_369));
				precise float vertex_unnamed_383 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_193))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_148))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_54))), vertex_input_0.x, vertex_unnamed_370));
				float vertex_unnamed_390 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_236))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_237))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_238)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_399 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_284))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_285))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_286)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_408 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_329))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_330))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_331)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = rsqrt(dot(float3(vertex_unnamed_390, vertex_unnamed_399, vertex_unnamed_408), float3(vertex_unnamed_390, vertex_unnamed_399, vertex_unnamed_408)));
				precise float vertex_unnamed_415 = vertex_unnamed_414 * vertex_unnamed_390;
				precise float vertex_unnamed_416 = vertex_unnamed_414 * vertex_unnamed_399;
				precise float vertex_unnamed_417 = vertex_unnamed_414 * vertex_unnamed_408;
				float vertex_unnamed_437;
				float vertex_unnamed_439;
				float vertex_unnamed_441;
				vertex_unnamed_437 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_439 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_441 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_438;
				precise float vertex_unnamed_440;
				precise float vertex_unnamed_442;
				precise float vertex_unnamed_575;
				precise float vertex_unnamed_577;
				precise float vertex_unnamed_578;
				uint vertex_unnamed_579;
				uint vertex_unnamed_583;
				float vertex_unnamed_589;
				float vertex_unnamed_590;
				float vertex_unnamed_591;
				float vertex_unnamed_592;
				precise float vertex_unnamed_601;
				float vertex_unnamed_622;
				precise float vertex_unnamed_623;
				precise float vertex_unnamed_624;
				precise float vertex_unnamed_625;
				precise float vertex_unnamed_641;
				precise float vertex_unnamed_642;
				precise float vertex_unnamed_647;
				precise float vertex_unnamed_649;
				precise float vertex_unnamed_650;
				float vertex_unnamed_655;
				precise float vertex_unnamed_662;
				precise float vertex_unnamed_663;
				precise float vertex_unnamed_664;
				uint vertex_unnamed_665;
				precise float vertex_unnamed_671;
				precise float vertex_unnamed_672;
				precise float vertex_unnamed_673;
				precise float vertex_unnamed_674;
				precise float vertex_unnamed_675;
				precise float vertex_unnamed_676;
				for (uint vertex_unnamed_443 = 0u; !(int(vertex_unnamed_443) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_575 = (-0.0f) - vertex_unnamed_381, vertex_unnamed_577 = (-0.0f) - vertex_unnamed_382, vertex_unnamed_578 = (-0.0f) - vertex_unnamed_383, vertex_unnamed_579 = vertex_unnamed_443 + 15u, vertex_unnamed_583 = vertex_unnamed_443 + 15u, vertex_unnamed_589 = mad(vertex_unnamed_575, vertex_uniform_buffer_1[vertex_unnamed_579].w, vertex_uniform_buffer_1[vertex_unnamed_583].x), vertex_unnamed_590 = mad(vertex_unnamed_577, vertex_uniform_buffer_1[vertex_unnamed_579].w, vertex_uniform_buffer_1[vertex_unnamed_583].y), vertex_unnamed_591 = mad(vertex_unnamed_578, vertex_uniform_buffer_1[vertex_unnamed_579].w, vertex_uniform_buffer_1[vertex_unnamed_583].z), vertex_unnamed_592 = dot(float3(vertex_unnamed_589, vertex_unnamed_590, vertex_unnamed_591), float3(vertex_unnamed_589, vertex_unnamed_590, vertex_unnamed_591)), vertex_unnamed_601 = 1.0f / mad(vertex_uniform_buffer_1[vertex_unnamed_443 + 23u].z, vertex_unnamed_592, 1.0f), vertex_unnamed_622 = rsqrt(max(vertex_unnamed_592, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_623 = vertex_unnamed_622 * vertex_unnamed_589, vertex_unnamed_624 = vertex_unnamed_622 * vertex_unnamed_590, vertex_unnamed_625 = vertex_unnamed_622 * vertex_unnamed_591, vertex_unnamed_641 = (-0.0f) - vertex_uniform_buffer_1[vertex_unnamed_443 + 23u].x, vertex_unnamed_642 = max(dot(float3(vertex_unnamed_623, vertex_unnamed_624, vertex_unnamed_625), float3(vertex_uniform_buffer_1[vertex_unnamed_443 + 31u].xyz)), 0.0f) + vertex_unnamed_641, vertex_unnamed_647 = vertex_unnamed_642 * vertex_uniform_buffer_1[vertex_unnamed_443 + 23u].y, vertex_unnamed_649 = clamp(vertex_unnamed_647, 0.0f, 1.0f) * asfloat(((((0.0f != vertex_uniform_buffer_1[vertex_unnamed_443 + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[vertex_unnamed_443 + 23u].w < vertex_unnamed_592) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_601)), vertex_unnamed_650 = vertex_unnamed_649 * 0.5f, vertex_unnamed_655 = max(dot(float3(vertex_unnamed_415, vertex_unnamed_416, vertex_unnamed_417), float3(vertex_unnamed_623, vertex_unnamed_624, vertex_unnamed_625)), 0.0f), vertex_unnamed_662 = vertex_unnamed_655 * vertex_input_2.x, vertex_unnamed_663 = vertex_unnamed_655 * vertex_input_2.y, vertex_unnamed_664 = vertex_unnamed_655 * vertex_input_2.z, vertex_unnamed_665 = vertex_unnamed_443 + 7u, vertex_unnamed_671 = vertex_unnamed_662 * vertex_uniform_buffer_1[vertex_unnamed_665].x, vertex_unnamed_672 = vertex_unnamed_663 * vertex_uniform_buffer_1[vertex_unnamed_665].y, vertex_unnamed_673 = vertex_unnamed_664 * vertex_uniform_buffer_1[vertex_unnamed_665].z, vertex_unnamed_674 = vertex_unnamed_650 * vertex_unnamed_671, vertex_unnamed_675 = vertex_unnamed_650 * vertex_unnamed_672, vertex_unnamed_676 = vertex_unnamed_650 * vertex_unnamed_673, vertex_unnamed_442 = vertex_unnamed_441 + min(vertex_unnamed_674, 1.0f), vertex_unnamed_440 = vertex_unnamed_439 + min(vertex_unnamed_675, 1.0f), vertex_unnamed_438 = vertex_unnamed_437 + min(vertex_unnamed_676, 1.0f), vertex_unnamed_437 = vertex_unnamed_438, vertex_unnamed_439 = vertex_unnamed_440, vertex_unnamed_441 = vertex_unnamed_442, vertex_unnamed_443++)
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_441, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_439, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_437, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_489 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_490 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_491 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_492 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_523 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_489)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_524 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_490)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_525 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_491)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_526 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_492)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_534 = vertex_unnamed_524 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_535 = vertex_unnamed_524 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_536 = vertex_unnamed_524 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_537 = vertex_unnamed_524 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_526, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_525, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_523, vertex_unnamed_534)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_526, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_525, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_523, vertex_unnamed_535)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_526, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_525, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_523, vertex_unnamed_536)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_526, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_525, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_523, vertex_unnamed_537)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_1[31] = float4(unity_SpotDirection[0][0], unity_SpotDirection[0][1], unity_SpotDirection[0][2], unity_SpotDirection[0][3]);
				vertex_uniform_buffer_1[32] = float4(unity_SpotDirection[1][0], unity_SpotDirection[1][1], unity_SpotDirection[1][2], unity_SpotDirection[1][3]);
				vertex_uniform_buffer_1[33] = float4(unity_SpotDirection[2][0], unity_SpotDirection[2][1], unity_SpotDirection[2][2], unity_SpotDirection[2][3]);
				vertex_uniform_buffer_1[34] = float4(unity_SpotDirection[3][0], unity_SpotDirection[3][1], unity_SpotDirection[3][2], unity_SpotDirection[3][3]);
				vertex_uniform_buffer_1[35] = float4(unity_SpotDirection[4][0], unity_SpotDirection[4][1], unity_SpotDirection[4][2], unity_SpotDirection[4][3]);
				vertex_uniform_buffer_1[36] = float4(unity_SpotDirection[5][0], unity_SpotDirection[5][1], unity_SpotDirection[5][2], unity_SpotDirection[5][3]);
				vertex_uniform_buffer_1[37] = float4(unity_SpotDirection[6][0], unity_SpotDirection[6][1], unity_SpotDirection[6][2], unity_SpotDirection[6][3]);
				vertex_uniform_buffer_1[38] = float4(unity_SpotDirection[7][0], unity_SpotDirection[7][1], unity_SpotDirection[7][2], unity_SpotDirection[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_34 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_50 = fragment_unnamed_34.x * fragment_input_0.x;
				precise float fragment_unnamed_51 = fragment_unnamed_34.y * fragment_input_0.y;
				precise float fragment_unnamed_52 = fragment_unnamed_34.z * fragment_input_0.z;
				precise float fragment_unnamed_53 = fragment_unnamed_34.w * fragment_input_0.w;
				fragment_output_0.x = fragment_unnamed_50;
				fragment_output_0.y = fragment_unnamed_51;
				fragment_output_0.z = fragment_unnamed_52;
				fragment_output_0.w = fragment_unnamed_53;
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

			#endif // defined(SPOT) && !defined(POINT) && !defined(FOG_LINEAR) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_LINEAR) && !defined(POINT) && !defined(SPOT) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightColor[8];
			float4 unity_LightPosition[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[23];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443 = asfloat(0u);
				float vertex_unnamed_444;
				float vertex_unnamed_446;
				float vertex_unnamed_448;
				vertex_unnamed_444 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_446 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_448 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_445;
				precise float vertex_unnamed_447;
				precise float vertex_unnamed_449;
				float vertex_unnamed_604;
				precise float vertex_unnamed_611;
				precise float vertex_unnamed_612;
				precise float vertex_unnamed_613;
				uint vertex_unnamed_615;
				precise float vertex_unnamed_621;
				precise float vertex_unnamed_622;
				precise float vertex_unnamed_623;
				precise float vertex_unnamed_624;
				precise float vertex_unnamed_626;
				precise float vertex_unnamed_627;
				for (float vertex_unnamed_450 = vertex_unnamed_443; !(int(asuint(vertex_unnamed_450)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_604 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 15u].xyz)), 0.0f), vertex_unnamed_611 = vertex_unnamed_604 * vertex_input_2.x, vertex_unnamed_612 = vertex_unnamed_604 * vertex_input_2.y, vertex_unnamed_613 = vertex_unnamed_604 * vertex_input_2.z, vertex_unnamed_615 = asuint(vertex_unnamed_450) + 7u, vertex_unnamed_621 = vertex_unnamed_611 * vertex_uniform_buffer_1[vertex_unnamed_615].x, vertex_unnamed_622 = vertex_unnamed_612 * vertex_uniform_buffer_1[vertex_unnamed_615].y, vertex_unnamed_623 = vertex_unnamed_613 * vertex_uniform_buffer_1[vertex_unnamed_615].z, vertex_unnamed_624 = vertex_unnamed_621 * 0.5f, vertex_unnamed_626 = vertex_unnamed_622 * 0.5f, vertex_unnamed_627 = vertex_unnamed_623 * 0.5f, vertex_unnamed_449 = vertex_unnamed_448 + min(vertex_unnamed_624, 1.0f), vertex_unnamed_445 = vertex_unnamed_444 + min(vertex_unnamed_626, 1.0f), vertex_unnamed_447 = vertex_unnamed_446 + min(vertex_unnamed_627, 1.0f), vertex_unnamed_444 = vertex_unnamed_445, vertex_unnamed_446 = vertex_unnamed_447, vertex_unnamed_448 = vertex_unnamed_449, vertex_unnamed_450 = asfloat(asuint(vertex_unnamed_450) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_448, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_444, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_446, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				vertex_output_1 = clamp(mad(sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))), vertex_uniform_buffer_4[1u].z, vertex_uniform_buffer_4[1u].w), 0.0f, 1.0f);
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_510 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_511 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_544 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_510)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_545 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_511)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_553 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_554 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_555 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_556 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_542, vertex_unnamed_553)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_542, vertex_unnamed_554)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_542, vertex_unnamed_555)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_542, vertex_unnamed_556)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[7] = float4(unity_LightColor[0][0], unity_LightColor[0][1], unity_LightColor[0][2], unity_LightColor[0][3]);
				vertex_uniform_buffer_1[8] = float4(unity_LightColor[1][0], unity_LightColor[1][1], unity_LightColor[1][2], unity_LightColor[1][3]);
				vertex_uniform_buffer_1[9] = float4(unity_LightColor[2][0], unity_LightColor[2][1], unity_LightColor[2][2], unity_LightColor[2][3]);
				vertex_uniform_buffer_1[10] = float4(unity_LightColor[3][0], unity_LightColor[3][1], unity_LightColor[3][2], unity_LightColor[3][3]);
				vertex_uniform_buffer_1[11] = float4(unity_LightColor[4][0], unity_LightColor[4][1], unity_LightColor[4][2], unity_LightColor[4][3]);
				vertex_uniform_buffer_1[12] = float4(unity_LightColor[5][0], unity_LightColor[5][1], unity_LightColor[5][2], unity_LightColor[5][3]);
				vertex_uniform_buffer_1[13] = float4(unity_LightColor[6][0], unity_LightColor[6][1], unity_LightColor[6][2], unity_LightColor[6][3]);
				vertex_uniform_buffer_1[14] = float4(unity_LightColor[7][0], unity_LightColor[7][1], unity_LightColor[7][2], unity_LightColor[7][3]);

				vertex_uniform_buffer_1[15] = float4(unity_LightPosition[0][0], unity_LightPosition[0][1], unity_LightPosition[0][2], unity_LightPosition[0][3]);
				vertex_uniform_buffer_1[16] = float4(unity_LightPosition[1][0], unity_LightPosition[1][1], unity_LightPosition[1][2], unity_LightPosition[1][3]);
				vertex_uniform_buffer_1[17] = float4(unity_LightPosition[2][0], unity_LightPosition[2][1], unity_LightPosition[2][2], unity_LightPosition[2][3]);
				vertex_uniform_buffer_1[18] = float4(unity_LightPosition[3][0], unity_LightPosition[3][1], unity_LightPosition[3][2], unity_LightPosition[3][3]);
				vertex_uniform_buffer_1[19] = float4(unity_LightPosition[4][0], unity_LightPosition[4][1], unity_LightPosition[4][2], unity_LightPosition[4][3]);
				vertex_uniform_buffer_1[20] = float4(unity_LightPosition[5][0], unity_LightPosition[5][1], unity_LightPosition[5][2], unity_LightPosition[5][3]);
				vertex_uniform_buffer_1[21] = float4(unity_LightPosition[6][0], unity_LightPosition[6][1], unity_LightPosition[6][2], unity_LightPosition[6][3]);
				vertex_uniform_buffer_1[22] = float4(unity_LightPosition[7][0], unity_LightPosition[7][1], unity_LightPosition[7][2], unity_LightPosition[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_LINEAR) && !defined(POINT) && !defined(SPOT) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_LINEAR) && defined(POINT) && !defined(SPOT) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[31];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443 = asfloat(0u);
				float vertex_unnamed_444;
				float vertex_unnamed_446;
				float vertex_unnamed_448;
				vertex_unnamed_444 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_446 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_448 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_445;
				precise float vertex_unnamed_447;
				precise float vertex_unnamed_449;
				precise float vertex_unnamed_594;
				precise float vertex_unnamed_596;
				precise float vertex_unnamed_597;
				uint vertex_unnamed_599;
				uint vertex_unnamed_604;
				float vertex_unnamed_610;
				float vertex_unnamed_611;
				float vertex_unnamed_612;
				float vertex_unnamed_613;
				precise float vertex_unnamed_623;
				float vertex_unnamed_642;
				precise float vertex_unnamed_643;
				precise float vertex_unnamed_644;
				precise float vertex_unnamed_645;
				precise float vertex_unnamed_646;
				float vertex_unnamed_651;
				float vertex_unnamed_655;
				precise float vertex_unnamed_662;
				precise float vertex_unnamed_663;
				precise float vertex_unnamed_664;
				uint vertex_unnamed_666;
				precise float vertex_unnamed_672;
				precise float vertex_unnamed_673;
				precise float vertex_unnamed_674;
				precise float vertex_unnamed_675;
				precise float vertex_unnamed_676;
				precise float vertex_unnamed_677;
				for (float vertex_unnamed_450 = vertex_unnamed_443; !(int(asuint(vertex_unnamed_450)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_594 = (-0.0f) - vertex_unnamed_387, vertex_unnamed_596 = (-0.0f) - vertex_unnamed_388, vertex_unnamed_597 = (-0.0f) - vertex_unnamed_389, vertex_unnamed_599 = asuint(vertex_unnamed_450) + 15u, vertex_unnamed_604 = asuint(vertex_unnamed_450) + 15u, vertex_unnamed_610 = mad(vertex_unnamed_594, vertex_uniform_buffer_1[vertex_unnamed_599].w, vertex_uniform_buffer_1[vertex_unnamed_604].x), vertex_unnamed_611 = mad(vertex_unnamed_596, vertex_uniform_buffer_1[vertex_unnamed_599].w, vertex_uniform_buffer_1[vertex_unnamed_604].y), vertex_unnamed_612 = mad(vertex_unnamed_597, vertex_uniform_buffer_1[vertex_unnamed_599].w, vertex_uniform_buffer_1[vertex_unnamed_604].z), vertex_unnamed_613 = dot(float3(vertex_unnamed_610, vertex_unnamed_611, vertex_unnamed_612), float3(vertex_unnamed_610, vertex_unnamed_611, vertex_unnamed_612)), vertex_unnamed_623 = 1.0f / mad(vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 23u].z, vertex_unnamed_613, 1.0f), vertex_unnamed_642 = rsqrt(max(vertex_unnamed_613, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_643 = vertex_unnamed_642 * vertex_unnamed_610, vertex_unnamed_644 = vertex_unnamed_642 * vertex_unnamed_611, vertex_unnamed_645 = vertex_unnamed_642 * vertex_unnamed_612, vertex_unnamed_646 = vertex_unnamed_623 * 0.5f, vertex_unnamed_651 = asfloat(((((0.0f != vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 23u].w < vertex_unnamed_613) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_646)), vertex_unnamed_655 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_unnamed_643, vertex_unnamed_644, vertex_unnamed_645)), 0.0f), vertex_unnamed_662 = vertex_unnamed_655 * vertex_input_2.x, vertex_unnamed_663 = vertex_unnamed_655 * vertex_input_2.y, vertex_unnamed_664 = vertex_unnamed_655 * vertex_input_2.z, vertex_unnamed_666 = asuint(vertex_unnamed_450) + 7u, vertex_unnamed_672 = vertex_unnamed_662 * vertex_uniform_buffer_1[vertex_unnamed_666].x, vertex_unnamed_673 = vertex_unnamed_663 * vertex_uniform_buffer_1[vertex_unnamed_666].y, vertex_unnamed_674 = vertex_unnamed_664 * vertex_uniform_buffer_1[vertex_unnamed_666].z, vertex_unnamed_675 = vertex_unnamed_651 * vertex_unnamed_672, vertex_unnamed_676 = vertex_unnamed_651 * vertex_unnamed_673, vertex_unnamed_677 = vertex_unnamed_651 * vertex_unnamed_674, vertex_unnamed_449 = vertex_unnamed_448 + min(vertex_unnamed_675, 1.0f), vertex_unnamed_447 = vertex_unnamed_446 + min(vertex_unnamed_676, 1.0f), vertex_unnamed_445 = vertex_unnamed_444 + min(vertex_unnamed_677, 1.0f), vertex_unnamed_444 = vertex_unnamed_445, vertex_unnamed_446 = vertex_unnamed_447, vertex_unnamed_448 = vertex_unnamed_449, vertex_unnamed_450 = asfloat(asuint(vertex_unnamed_450) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_448, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_446, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_444, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				vertex_output_1 = clamp(mad(sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))), vertex_uniform_buffer_4[1u].z, vertex_uniform_buffer_4[1u].w), 0.0f, 1.0f);
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_510 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_511 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_544 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_510)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_545 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_511)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_553 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_554 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_555 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_556 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_542, vertex_unnamed_553)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_542, vertex_unnamed_554)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_542, vertex_unnamed_555)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_542, vertex_unnamed_556)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_LINEAR) && defined(POINT) && !defined(SPOT) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_LINEAR) && defined(SPOT) && !defined(POINT) && !defined(FOG_EXP) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4 unity_SpotDirection[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[39];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443;
				float vertex_unnamed_445;
				float vertex_unnamed_447;
				vertex_unnamed_443 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_445 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_447 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_444;
				precise float vertex_unnamed_446;
				precise float vertex_unnamed_448;
				precise float vertex_unnamed_592;
				precise float vertex_unnamed_594;
				precise float vertex_unnamed_595;
				uint vertex_unnamed_596;
				uint vertex_unnamed_600;
				float vertex_unnamed_606;
				float vertex_unnamed_607;
				float vertex_unnamed_608;
				float vertex_unnamed_609;
				precise float vertex_unnamed_618;
				float vertex_unnamed_639;
				precise float vertex_unnamed_640;
				precise float vertex_unnamed_641;
				precise float vertex_unnamed_642;
				precise float vertex_unnamed_658;
				precise float vertex_unnamed_659;
				precise float vertex_unnamed_664;
				precise float vertex_unnamed_666;
				precise float vertex_unnamed_667;
				float vertex_unnamed_672;
				precise float vertex_unnamed_679;
				precise float vertex_unnamed_680;
				precise float vertex_unnamed_681;
				uint vertex_unnamed_682;
				precise float vertex_unnamed_688;
				precise float vertex_unnamed_689;
				precise float vertex_unnamed_690;
				precise float vertex_unnamed_691;
				precise float vertex_unnamed_692;
				precise float vertex_unnamed_693;
				for (uint vertex_unnamed_449 = 0u; !(int(vertex_unnamed_449) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_592 = (-0.0f) - vertex_unnamed_387, vertex_unnamed_594 = (-0.0f) - vertex_unnamed_388, vertex_unnamed_595 = (-0.0f) - vertex_unnamed_389, vertex_unnamed_596 = vertex_unnamed_449 + 15u, vertex_unnamed_600 = vertex_unnamed_449 + 15u, vertex_unnamed_606 = mad(vertex_unnamed_592, vertex_uniform_buffer_1[vertex_unnamed_596].w, vertex_uniform_buffer_1[vertex_unnamed_600].x), vertex_unnamed_607 = mad(vertex_unnamed_594, vertex_uniform_buffer_1[vertex_unnamed_596].w, vertex_uniform_buffer_1[vertex_unnamed_600].y), vertex_unnamed_608 = mad(vertex_unnamed_595, vertex_uniform_buffer_1[vertex_unnamed_596].w, vertex_uniform_buffer_1[vertex_unnamed_600].z), vertex_unnamed_609 = dot(float3(vertex_unnamed_606, vertex_unnamed_607, vertex_unnamed_608), float3(vertex_unnamed_606, vertex_unnamed_607, vertex_unnamed_608)), vertex_unnamed_618 = 1.0f / mad(vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].z, vertex_unnamed_609, 1.0f), vertex_unnamed_639 = rsqrt(max(vertex_unnamed_609, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_640 = vertex_unnamed_639 * vertex_unnamed_606, vertex_unnamed_641 = vertex_unnamed_639 * vertex_unnamed_607, vertex_unnamed_642 = vertex_unnamed_639 * vertex_unnamed_608, vertex_unnamed_658 = (-0.0f) - vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].x, vertex_unnamed_659 = max(dot(float3(vertex_unnamed_640, vertex_unnamed_641, vertex_unnamed_642), float3(vertex_uniform_buffer_1[vertex_unnamed_449 + 31u].xyz)), 0.0f) + vertex_unnamed_658, vertex_unnamed_664 = vertex_unnamed_659 * vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].y, vertex_unnamed_666 = clamp(vertex_unnamed_664, 0.0f, 1.0f) * asfloat(((((0.0f != vertex_uniform_buffer_1[vertex_unnamed_449 + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].w < vertex_unnamed_609) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_618)), vertex_unnamed_667 = vertex_unnamed_666 * 0.5f, vertex_unnamed_672 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_unnamed_640, vertex_unnamed_641, vertex_unnamed_642)), 0.0f), vertex_unnamed_679 = vertex_unnamed_672 * vertex_input_2.x, vertex_unnamed_680 = vertex_unnamed_672 * vertex_input_2.y, vertex_unnamed_681 = vertex_unnamed_672 * vertex_input_2.z, vertex_unnamed_682 = vertex_unnamed_449 + 7u, vertex_unnamed_688 = vertex_unnamed_679 * vertex_uniform_buffer_1[vertex_unnamed_682].x, vertex_unnamed_689 = vertex_unnamed_680 * vertex_uniform_buffer_1[vertex_unnamed_682].y, vertex_unnamed_690 = vertex_unnamed_681 * vertex_uniform_buffer_1[vertex_unnamed_682].z, vertex_unnamed_691 = vertex_unnamed_667 * vertex_unnamed_688, vertex_unnamed_692 = vertex_unnamed_667 * vertex_unnamed_689, vertex_unnamed_693 = vertex_unnamed_667 * vertex_unnamed_690, vertex_unnamed_448 = vertex_unnamed_447 + min(vertex_unnamed_691, 1.0f), vertex_unnamed_446 = vertex_unnamed_445 + min(vertex_unnamed_692, 1.0f), vertex_unnamed_444 = vertex_unnamed_443 + min(vertex_unnamed_693, 1.0f), vertex_unnamed_443 = vertex_unnamed_444, vertex_unnamed_445 = vertex_unnamed_446, vertex_unnamed_447 = vertex_unnamed_448, vertex_unnamed_449++)
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_447, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_445, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_443, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				vertex_output_1 = clamp(mad(sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))), vertex_uniform_buffer_4[1u].z, vertex_uniform_buffer_4[1u].w), 0.0f, 1.0f);
				precise float vertex_unnamed_506 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_507 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_540 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_506)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_541 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_507)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_551 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_552 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_553 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_554 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_540, vertex_unnamed_551)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_540, vertex_unnamed_552)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_540, vertex_unnamed_553)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_540, vertex_unnamed_554)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_1[31] = float4(unity_SpotDirection[0][0], unity_SpotDirection[0][1], unity_SpotDirection[0][2], unity_SpotDirection[0][3]);
				vertex_uniform_buffer_1[32] = float4(unity_SpotDirection[1][0], unity_SpotDirection[1][1], unity_SpotDirection[1][2], unity_SpotDirection[1][3]);
				vertex_uniform_buffer_1[33] = float4(unity_SpotDirection[2][0], unity_SpotDirection[2][1], unity_SpotDirection[2][2], unity_SpotDirection[2][3]);
				vertex_uniform_buffer_1[34] = float4(unity_SpotDirection[3][0], unity_SpotDirection[3][1], unity_SpotDirection[3][2], unity_SpotDirection[3][3]);
				vertex_uniform_buffer_1[35] = float4(unity_SpotDirection[4][0], unity_SpotDirection[4][1], unity_SpotDirection[4][2], unity_SpotDirection[4][3]);
				vertex_uniform_buffer_1[36] = float4(unity_SpotDirection[5][0], unity_SpotDirection[5][1], unity_SpotDirection[5][2], unity_SpotDirection[5][3]);
				vertex_uniform_buffer_1[37] = float4(unity_SpotDirection[6][0], unity_SpotDirection[6][1], unity_SpotDirection[6][2], unity_SpotDirection[6][3]);
				vertex_uniform_buffer_1[38] = float4(unity_SpotDirection[7][0], unity_SpotDirection[7][1], unity_SpotDirection[7][2], unity_SpotDirection[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_LINEAR) && defined(SPOT) && !defined(POINT) && !defined(FOG_EXP) && !defined(FOG_EXP2)


			#if defined(FOG_EXP) && !defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightColor[8];
			float4 unity_LightPosition[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[23];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443 = asfloat(0u);
				float vertex_unnamed_444;
				float vertex_unnamed_446;
				float vertex_unnamed_448;
				vertex_unnamed_444 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_446 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_448 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_445;
				precise float vertex_unnamed_447;
				precise float vertex_unnamed_449;
				float vertex_unnamed_604;
				precise float vertex_unnamed_611;
				precise float vertex_unnamed_612;
				precise float vertex_unnamed_613;
				uint vertex_unnamed_615;
				precise float vertex_unnamed_621;
				precise float vertex_unnamed_622;
				precise float vertex_unnamed_623;
				precise float vertex_unnamed_624;
				precise float vertex_unnamed_626;
				precise float vertex_unnamed_627;
				for (float vertex_unnamed_450 = vertex_unnamed_443; !(int(asuint(vertex_unnamed_450)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_604 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 15u].xyz)), 0.0f), vertex_unnamed_611 = vertex_unnamed_604 * vertex_input_2.x, vertex_unnamed_612 = vertex_unnamed_604 * vertex_input_2.y, vertex_unnamed_613 = vertex_unnamed_604 * vertex_input_2.z, vertex_unnamed_615 = asuint(vertex_unnamed_450) + 7u, vertex_unnamed_621 = vertex_unnamed_611 * vertex_uniform_buffer_1[vertex_unnamed_615].x, vertex_unnamed_622 = vertex_unnamed_612 * vertex_uniform_buffer_1[vertex_unnamed_615].y, vertex_unnamed_623 = vertex_unnamed_613 * vertex_uniform_buffer_1[vertex_unnamed_615].z, vertex_unnamed_624 = vertex_unnamed_621 * 0.5f, vertex_unnamed_626 = vertex_unnamed_622 * 0.5f, vertex_unnamed_627 = vertex_unnamed_623 * 0.5f, vertex_unnamed_449 = vertex_unnamed_448 + min(vertex_unnamed_624, 1.0f), vertex_unnamed_445 = vertex_unnamed_444 + min(vertex_unnamed_626, 1.0f), vertex_unnamed_447 = vertex_unnamed_446 + min(vertex_unnamed_627, 1.0f), vertex_unnamed_444 = vertex_unnamed_445, vertex_unnamed_446 = vertex_unnamed_447, vertex_unnamed_448 = vertex_unnamed_449, vertex_unnamed_450 = asfloat(asuint(vertex_unnamed_450) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_448, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_444, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_446, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_495 = sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))) * vertex_uniform_buffer_4[1u].y;
				precise float vertex_unnamed_496 = (-0.0f) - vertex_unnamed_495;
				vertex_output_1 = min(exp2(vertex_unnamed_496), 1.0f);
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_510 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_511 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_544 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_510)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_545 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_511)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_553 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_554 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_555 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_556 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_542, vertex_unnamed_553)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_542, vertex_unnamed_554)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_542, vertex_unnamed_555)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_542, vertex_unnamed_556)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[7] = float4(unity_LightColor[0][0], unity_LightColor[0][1], unity_LightColor[0][2], unity_LightColor[0][3]);
				vertex_uniform_buffer_1[8] = float4(unity_LightColor[1][0], unity_LightColor[1][1], unity_LightColor[1][2], unity_LightColor[1][3]);
				vertex_uniform_buffer_1[9] = float4(unity_LightColor[2][0], unity_LightColor[2][1], unity_LightColor[2][2], unity_LightColor[2][3]);
				vertex_uniform_buffer_1[10] = float4(unity_LightColor[3][0], unity_LightColor[3][1], unity_LightColor[3][2], unity_LightColor[3][3]);
				vertex_uniform_buffer_1[11] = float4(unity_LightColor[4][0], unity_LightColor[4][1], unity_LightColor[4][2], unity_LightColor[4][3]);
				vertex_uniform_buffer_1[12] = float4(unity_LightColor[5][0], unity_LightColor[5][1], unity_LightColor[5][2], unity_LightColor[5][3]);
				vertex_uniform_buffer_1[13] = float4(unity_LightColor[6][0], unity_LightColor[6][1], unity_LightColor[6][2], unity_LightColor[6][3]);
				vertex_uniform_buffer_1[14] = float4(unity_LightColor[7][0], unity_LightColor[7][1], unity_LightColor[7][2], unity_LightColor[7][3]);

				vertex_uniform_buffer_1[15] = float4(unity_LightPosition[0][0], unity_LightPosition[0][1], unity_LightPosition[0][2], unity_LightPosition[0][3]);
				vertex_uniform_buffer_1[16] = float4(unity_LightPosition[1][0], unity_LightPosition[1][1], unity_LightPosition[1][2], unity_LightPosition[1][3]);
				vertex_uniform_buffer_1[17] = float4(unity_LightPosition[2][0], unity_LightPosition[2][1], unity_LightPosition[2][2], unity_LightPosition[2][3]);
				vertex_uniform_buffer_1[18] = float4(unity_LightPosition[3][0], unity_LightPosition[3][1], unity_LightPosition[3][2], unity_LightPosition[3][3]);
				vertex_uniform_buffer_1[19] = float4(unity_LightPosition[4][0], unity_LightPosition[4][1], unity_LightPosition[4][2], unity_LightPosition[4][3]);
				vertex_uniform_buffer_1[20] = float4(unity_LightPosition[5][0], unity_LightPosition[5][1], unity_LightPosition[5][2], unity_LightPosition[5][3]);
				vertex_uniform_buffer_1[21] = float4(unity_LightPosition[6][0], unity_LightPosition[6][1], unity_LightPosition[6][2], unity_LightPosition[6][3]);
				vertex_uniform_buffer_1[22] = float4(unity_LightPosition[7][0], unity_LightPosition[7][1], unity_LightPosition[7][2], unity_LightPosition[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_EXP) && !defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)


			#if defined(FOG_EXP) && defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[31];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443 = asfloat(0u);
				float vertex_unnamed_444;
				float vertex_unnamed_446;
				float vertex_unnamed_448;
				vertex_unnamed_444 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_446 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_448 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_445;
				precise float vertex_unnamed_447;
				precise float vertex_unnamed_449;
				precise float vertex_unnamed_594;
				precise float vertex_unnamed_595;
				precise float vertex_unnamed_596;
				uint vertex_unnamed_598;
				uint vertex_unnamed_603;
				float vertex_unnamed_609;
				float vertex_unnamed_610;
				float vertex_unnamed_611;
				float vertex_unnamed_612;
				precise float vertex_unnamed_622;
				float vertex_unnamed_641;
				precise float vertex_unnamed_642;
				precise float vertex_unnamed_643;
				precise float vertex_unnamed_644;
				precise float vertex_unnamed_645;
				float vertex_unnamed_650;
				float vertex_unnamed_654;
				precise float vertex_unnamed_661;
				precise float vertex_unnamed_662;
				precise float vertex_unnamed_663;
				uint vertex_unnamed_665;
				precise float vertex_unnamed_671;
				precise float vertex_unnamed_672;
				precise float vertex_unnamed_673;
				precise float vertex_unnamed_674;
				precise float vertex_unnamed_675;
				precise float vertex_unnamed_676;
				for (float vertex_unnamed_450 = vertex_unnamed_443; !(int(asuint(vertex_unnamed_450)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_594 = (-0.0f) - vertex_unnamed_387, vertex_unnamed_595 = (-0.0f) - vertex_unnamed_388, vertex_unnamed_596 = (-0.0f) - vertex_unnamed_389, vertex_unnamed_598 = asuint(vertex_unnamed_450) + 15u, vertex_unnamed_603 = asuint(vertex_unnamed_450) + 15u, vertex_unnamed_609 = mad(vertex_unnamed_594, vertex_uniform_buffer_1[vertex_unnamed_598].w, vertex_uniform_buffer_1[vertex_unnamed_603].x), vertex_unnamed_610 = mad(vertex_unnamed_595, vertex_uniform_buffer_1[vertex_unnamed_598].w, vertex_uniform_buffer_1[vertex_unnamed_603].y), vertex_unnamed_611 = mad(vertex_unnamed_596, vertex_uniform_buffer_1[vertex_unnamed_598].w, vertex_uniform_buffer_1[vertex_unnamed_603].z), vertex_unnamed_612 = dot(float3(vertex_unnamed_609, vertex_unnamed_610, vertex_unnamed_611), float3(vertex_unnamed_609, vertex_unnamed_610, vertex_unnamed_611)), vertex_unnamed_622 = 1.0f / mad(vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 23u].z, vertex_unnamed_612, 1.0f), vertex_unnamed_641 = rsqrt(max(vertex_unnamed_612, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_642 = vertex_unnamed_641 * vertex_unnamed_609, vertex_unnamed_643 = vertex_unnamed_641 * vertex_unnamed_610, vertex_unnamed_644 = vertex_unnamed_641 * vertex_unnamed_611, vertex_unnamed_645 = vertex_unnamed_622 * 0.5f, vertex_unnamed_650 = asfloat(((((0.0f != vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 23u].w < vertex_unnamed_612) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_645)), vertex_unnamed_654 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_unnamed_642, vertex_unnamed_643, vertex_unnamed_644)), 0.0f), vertex_unnamed_661 = vertex_unnamed_654 * vertex_input_2.x, vertex_unnamed_662 = vertex_unnamed_654 * vertex_input_2.y, vertex_unnamed_663 = vertex_unnamed_654 * vertex_input_2.z, vertex_unnamed_665 = asuint(vertex_unnamed_450) + 7u, vertex_unnamed_671 = vertex_unnamed_661 * vertex_uniform_buffer_1[vertex_unnamed_665].x, vertex_unnamed_672 = vertex_unnamed_662 * vertex_uniform_buffer_1[vertex_unnamed_665].y, vertex_unnamed_673 = vertex_unnamed_663 * vertex_uniform_buffer_1[vertex_unnamed_665].z, vertex_unnamed_674 = vertex_unnamed_650 * vertex_unnamed_671, vertex_unnamed_675 = vertex_unnamed_650 * vertex_unnamed_672, vertex_unnamed_676 = vertex_unnamed_650 * vertex_unnamed_673, vertex_unnamed_449 = vertex_unnamed_448 + min(vertex_unnamed_674, 1.0f), vertex_unnamed_447 = vertex_unnamed_446 + min(vertex_unnamed_675, 1.0f), vertex_unnamed_445 = vertex_unnamed_444 + min(vertex_unnamed_676, 1.0f), vertex_unnamed_444 = vertex_unnamed_445, vertex_unnamed_446 = vertex_unnamed_447, vertex_unnamed_448 = vertex_unnamed_449, vertex_unnamed_450 = asfloat(asuint(vertex_unnamed_450) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_448, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_446, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_444, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_495 = sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))) * vertex_uniform_buffer_4[1u].y;
				precise float vertex_unnamed_496 = (-0.0f) - vertex_unnamed_495;
				vertex_output_1 = min(exp2(vertex_unnamed_496), 1.0f);
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_510 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_511 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_544 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_510)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_545 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_511)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_553 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_554 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_555 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_556 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_542, vertex_unnamed_553)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_542, vertex_unnamed_554)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_542, vertex_unnamed_555)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_542, vertex_unnamed_556)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_EXP) && defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)


			#if defined(FOG_EXP) && defined(SPOT) && !defined(POINT) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4 unity_SpotDirection[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[39];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443;
				float vertex_unnamed_445;
				float vertex_unnamed_447;
				vertex_unnamed_443 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_445 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_447 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_444;
				precise float vertex_unnamed_446;
				precise float vertex_unnamed_448;
				precise float vertex_unnamed_592;
				precise float vertex_unnamed_593;
				precise float vertex_unnamed_594;
				uint vertex_unnamed_595;
				uint vertex_unnamed_599;
				float vertex_unnamed_605;
				float vertex_unnamed_606;
				float vertex_unnamed_607;
				float vertex_unnamed_608;
				precise float vertex_unnamed_617;
				float vertex_unnamed_638;
				precise float vertex_unnamed_639;
				precise float vertex_unnamed_640;
				precise float vertex_unnamed_641;
				precise float vertex_unnamed_657;
				precise float vertex_unnamed_658;
				precise float vertex_unnamed_663;
				precise float vertex_unnamed_665;
				precise float vertex_unnamed_666;
				float vertex_unnamed_671;
				precise float vertex_unnamed_678;
				precise float vertex_unnamed_679;
				precise float vertex_unnamed_680;
				uint vertex_unnamed_681;
				precise float vertex_unnamed_687;
				precise float vertex_unnamed_688;
				precise float vertex_unnamed_689;
				precise float vertex_unnamed_690;
				precise float vertex_unnamed_691;
				precise float vertex_unnamed_692;
				for (uint vertex_unnamed_449 = 0u; !(int(vertex_unnamed_449) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_592 = (-0.0f) - vertex_unnamed_387, vertex_unnamed_593 = (-0.0f) - vertex_unnamed_388, vertex_unnamed_594 = (-0.0f) - vertex_unnamed_389, vertex_unnamed_595 = vertex_unnamed_449 + 15u, vertex_unnamed_599 = vertex_unnamed_449 + 15u, vertex_unnamed_605 = mad(vertex_unnamed_592, vertex_uniform_buffer_1[vertex_unnamed_595].w, vertex_uniform_buffer_1[vertex_unnamed_599].x), vertex_unnamed_606 = mad(vertex_unnamed_593, vertex_uniform_buffer_1[vertex_unnamed_595].w, vertex_uniform_buffer_1[vertex_unnamed_599].y), vertex_unnamed_607 = mad(vertex_unnamed_594, vertex_uniform_buffer_1[vertex_unnamed_595].w, vertex_uniform_buffer_1[vertex_unnamed_599].z), vertex_unnamed_608 = dot(float3(vertex_unnamed_605, vertex_unnamed_606, vertex_unnamed_607), float3(vertex_unnamed_605, vertex_unnamed_606, vertex_unnamed_607)), vertex_unnamed_617 = 1.0f / mad(vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].z, vertex_unnamed_608, 1.0f), vertex_unnamed_638 = rsqrt(max(vertex_unnamed_608, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_639 = vertex_unnamed_638 * vertex_unnamed_605, vertex_unnamed_640 = vertex_unnamed_638 * vertex_unnamed_606, vertex_unnamed_641 = vertex_unnamed_638 * vertex_unnamed_607, vertex_unnamed_657 = (-0.0f) - vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].x, vertex_unnamed_658 = max(dot(float3(vertex_unnamed_639, vertex_unnamed_640, vertex_unnamed_641), float3(vertex_uniform_buffer_1[vertex_unnamed_449 + 31u].xyz)), 0.0f) + vertex_unnamed_657, vertex_unnamed_663 = vertex_unnamed_658 * vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].y, vertex_unnamed_665 = clamp(vertex_unnamed_663, 0.0f, 1.0f) * asfloat(((((0.0f != vertex_uniform_buffer_1[vertex_unnamed_449 + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].w < vertex_unnamed_608) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_617)), vertex_unnamed_666 = vertex_unnamed_665 * 0.5f, vertex_unnamed_671 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_unnamed_639, vertex_unnamed_640, vertex_unnamed_641)), 0.0f), vertex_unnamed_678 = vertex_unnamed_671 * vertex_input_2.x, vertex_unnamed_679 = vertex_unnamed_671 * vertex_input_2.y, vertex_unnamed_680 = vertex_unnamed_671 * vertex_input_2.z, vertex_unnamed_681 = vertex_unnamed_449 + 7u, vertex_unnamed_687 = vertex_unnamed_678 * vertex_uniform_buffer_1[vertex_unnamed_681].x, vertex_unnamed_688 = vertex_unnamed_679 * vertex_uniform_buffer_1[vertex_unnamed_681].y, vertex_unnamed_689 = vertex_unnamed_680 * vertex_uniform_buffer_1[vertex_unnamed_681].z, vertex_unnamed_690 = vertex_unnamed_666 * vertex_unnamed_687, vertex_unnamed_691 = vertex_unnamed_666 * vertex_unnamed_688, vertex_unnamed_692 = vertex_unnamed_666 * vertex_unnamed_689, vertex_unnamed_448 = vertex_unnamed_447 + min(vertex_unnamed_690, 1.0f), vertex_unnamed_446 = vertex_unnamed_445 + min(vertex_unnamed_691, 1.0f), vertex_unnamed_444 = vertex_unnamed_443 + min(vertex_unnamed_692, 1.0f), vertex_unnamed_443 = vertex_unnamed_444, vertex_unnamed_445 = vertex_unnamed_446, vertex_unnamed_447 = vertex_unnamed_448, vertex_unnamed_449++)
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_447, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_445, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_443, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_493 = sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))) * vertex_uniform_buffer_4[1u].y;
				precise float vertex_unnamed_494 = (-0.0f) - vertex_unnamed_493;
				vertex_output_1 = min(exp2(vertex_unnamed_494), 1.0f);
				precise float vertex_unnamed_506 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_507 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_540 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_506)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_541 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_507)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_551 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_552 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_553 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_554 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_540, vertex_unnamed_551)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_540, vertex_unnamed_552)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_540, vertex_unnamed_553)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_540, vertex_unnamed_554)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_1[31] = float4(unity_SpotDirection[0][0], unity_SpotDirection[0][1], unity_SpotDirection[0][2], unity_SpotDirection[0][3]);
				vertex_uniform_buffer_1[32] = float4(unity_SpotDirection[1][0], unity_SpotDirection[1][1], unity_SpotDirection[1][2], unity_SpotDirection[1][3]);
				vertex_uniform_buffer_1[33] = float4(unity_SpotDirection[2][0], unity_SpotDirection[2][1], unity_SpotDirection[2][2], unity_SpotDirection[2][3]);
				vertex_uniform_buffer_1[34] = float4(unity_SpotDirection[3][0], unity_SpotDirection[3][1], unity_SpotDirection[3][2], unity_SpotDirection[3][3]);
				vertex_uniform_buffer_1[35] = float4(unity_SpotDirection[4][0], unity_SpotDirection[4][1], unity_SpotDirection[4][2], unity_SpotDirection[4][3]);
				vertex_uniform_buffer_1[36] = float4(unity_SpotDirection[5][0], unity_SpotDirection[5][1], unity_SpotDirection[5][2], unity_SpotDirection[5][3]);
				vertex_uniform_buffer_1[37] = float4(unity_SpotDirection[6][0], unity_SpotDirection[6][1], unity_SpotDirection[6][2], unity_SpotDirection[6][3]);
				vertex_uniform_buffer_1[38] = float4(unity_SpotDirection[7][0], unity_SpotDirection[7][1], unity_SpotDirection[7][2], unity_SpotDirection[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_EXP) && defined(SPOT) && !defined(POINT) && !defined(FOG_LINEAR) && !defined(FOG_EXP2)


			#if defined(FOG_EXP2) && !defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightColor[8];
			float4 unity_LightPosition[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[23];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443 = asfloat(0u);
				float vertex_unnamed_444;
				float vertex_unnamed_446;
				float vertex_unnamed_448;
				vertex_unnamed_444 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_446 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_448 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_445;
				precise float vertex_unnamed_447;
				precise float vertex_unnamed_449;
				float vertex_unnamed_604;
				precise float vertex_unnamed_611;
				precise float vertex_unnamed_612;
				precise float vertex_unnamed_613;
				uint vertex_unnamed_615;
				precise float vertex_unnamed_621;
				precise float vertex_unnamed_622;
				precise float vertex_unnamed_623;
				precise float vertex_unnamed_624;
				precise float vertex_unnamed_626;
				precise float vertex_unnamed_627;
				for (float vertex_unnamed_450 = vertex_unnamed_443; !(int(asuint(vertex_unnamed_450)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_604 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 15u].xyz)), 0.0f), vertex_unnamed_611 = vertex_unnamed_604 * vertex_input_2.x, vertex_unnamed_612 = vertex_unnamed_604 * vertex_input_2.y, vertex_unnamed_613 = vertex_unnamed_604 * vertex_input_2.z, vertex_unnamed_615 = asuint(vertex_unnamed_450) + 7u, vertex_unnamed_621 = vertex_unnamed_611 * vertex_uniform_buffer_1[vertex_unnamed_615].x, vertex_unnamed_622 = vertex_unnamed_612 * vertex_uniform_buffer_1[vertex_unnamed_615].y, vertex_unnamed_623 = vertex_unnamed_613 * vertex_uniform_buffer_1[vertex_unnamed_615].z, vertex_unnamed_624 = vertex_unnamed_621 * 0.5f, vertex_unnamed_626 = vertex_unnamed_622 * 0.5f, vertex_unnamed_627 = vertex_unnamed_623 * 0.5f, vertex_unnamed_449 = vertex_unnamed_448 + min(vertex_unnamed_624, 1.0f), vertex_unnamed_445 = vertex_unnamed_444 + min(vertex_unnamed_626, 1.0f), vertex_unnamed_447 = vertex_unnamed_446 + min(vertex_unnamed_627, 1.0f), vertex_unnamed_444 = vertex_unnamed_445, vertex_unnamed_446 = vertex_unnamed_447, vertex_unnamed_448 = vertex_unnamed_449, vertex_unnamed_450 = asfloat(asuint(vertex_unnamed_450) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_448, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_444, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_446, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_495 = sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))) * vertex_uniform_buffer_4[1u].x;
				precise float vertex_unnamed_496 = (-0.0f) - vertex_unnamed_495;
				precise float vertex_unnamed_498 = vertex_unnamed_495 * vertex_unnamed_496;
				vertex_output_1 = exp2(vertex_unnamed_498);
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_510 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_511 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_544 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_510)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_545 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_511)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_553 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_554 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_555 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_556 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_542, vertex_unnamed_553)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_542, vertex_unnamed_554)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_542, vertex_unnamed_555)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_542, vertex_unnamed_556)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[7] = float4(unity_LightColor[0][0], unity_LightColor[0][1], unity_LightColor[0][2], unity_LightColor[0][3]);
				vertex_uniform_buffer_1[8] = float4(unity_LightColor[1][0], unity_LightColor[1][1], unity_LightColor[1][2], unity_LightColor[1][3]);
				vertex_uniform_buffer_1[9] = float4(unity_LightColor[2][0], unity_LightColor[2][1], unity_LightColor[2][2], unity_LightColor[2][3]);
				vertex_uniform_buffer_1[10] = float4(unity_LightColor[3][0], unity_LightColor[3][1], unity_LightColor[3][2], unity_LightColor[3][3]);
				vertex_uniform_buffer_1[11] = float4(unity_LightColor[4][0], unity_LightColor[4][1], unity_LightColor[4][2], unity_LightColor[4][3]);
				vertex_uniform_buffer_1[12] = float4(unity_LightColor[5][0], unity_LightColor[5][1], unity_LightColor[5][2], unity_LightColor[5][3]);
				vertex_uniform_buffer_1[13] = float4(unity_LightColor[6][0], unity_LightColor[6][1], unity_LightColor[6][2], unity_LightColor[6][3]);
				vertex_uniform_buffer_1[14] = float4(unity_LightColor[7][0], unity_LightColor[7][1], unity_LightColor[7][2], unity_LightColor[7][3]);

				vertex_uniform_buffer_1[15] = float4(unity_LightPosition[0][0], unity_LightPosition[0][1], unity_LightPosition[0][2], unity_LightPosition[0][3]);
				vertex_uniform_buffer_1[16] = float4(unity_LightPosition[1][0], unity_LightPosition[1][1], unity_LightPosition[1][2], unity_LightPosition[1][3]);
				vertex_uniform_buffer_1[17] = float4(unity_LightPosition[2][0], unity_LightPosition[2][1], unity_LightPosition[2][2], unity_LightPosition[2][3]);
				vertex_uniform_buffer_1[18] = float4(unity_LightPosition[3][0], unity_LightPosition[3][1], unity_LightPosition[3][2], unity_LightPosition[3][3]);
				vertex_uniform_buffer_1[19] = float4(unity_LightPosition[4][0], unity_LightPosition[4][1], unity_LightPosition[4][2], unity_LightPosition[4][3]);
				vertex_uniform_buffer_1[20] = float4(unity_LightPosition[5][0], unity_LightPosition[5][1], unity_LightPosition[5][2], unity_LightPosition[5][3]);
				vertex_uniform_buffer_1[21] = float4(unity_LightPosition[6][0], unity_LightPosition[6][1], unity_LightPosition[6][2], unity_LightPosition[6][3]);
				vertex_uniform_buffer_1[22] = float4(unity_LightPosition[7][0], unity_LightPosition[7][1], unity_LightPosition[7][2], unity_LightPosition[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_EXP2) && !defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP)


			#if defined(FOG_EXP2) && defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[31];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443 = asfloat(0u);
				float vertex_unnamed_444;
				float vertex_unnamed_446;
				float vertex_unnamed_448;
				vertex_unnamed_444 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_446 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_448 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_445;
				precise float vertex_unnamed_447;
				precise float vertex_unnamed_449;
				precise float vertex_unnamed_594;
				precise float vertex_unnamed_595;
				precise float vertex_unnamed_596;
				uint vertex_unnamed_598;
				uint vertex_unnamed_603;
				float vertex_unnamed_609;
				float vertex_unnamed_610;
				float vertex_unnamed_611;
				float vertex_unnamed_612;
				precise float vertex_unnamed_622;
				float vertex_unnamed_641;
				precise float vertex_unnamed_642;
				precise float vertex_unnamed_643;
				precise float vertex_unnamed_644;
				precise float vertex_unnamed_645;
				float vertex_unnamed_650;
				float vertex_unnamed_654;
				precise float vertex_unnamed_661;
				precise float vertex_unnamed_662;
				precise float vertex_unnamed_663;
				uint vertex_unnamed_665;
				precise float vertex_unnamed_671;
				precise float vertex_unnamed_672;
				precise float vertex_unnamed_673;
				precise float vertex_unnamed_674;
				precise float vertex_unnamed_675;
				precise float vertex_unnamed_676;
				for (float vertex_unnamed_450 = vertex_unnamed_443; !(int(asuint(vertex_unnamed_450)) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_594 = (-0.0f) - vertex_unnamed_387, vertex_unnamed_595 = (-0.0f) - vertex_unnamed_388, vertex_unnamed_596 = (-0.0f) - vertex_unnamed_389, vertex_unnamed_598 = asuint(vertex_unnamed_450) + 15u, vertex_unnamed_603 = asuint(vertex_unnamed_450) + 15u, vertex_unnamed_609 = mad(vertex_unnamed_594, vertex_uniform_buffer_1[vertex_unnamed_598].w, vertex_uniform_buffer_1[vertex_unnamed_603].x), vertex_unnamed_610 = mad(vertex_unnamed_595, vertex_uniform_buffer_1[vertex_unnamed_598].w, vertex_uniform_buffer_1[vertex_unnamed_603].y), vertex_unnamed_611 = mad(vertex_unnamed_596, vertex_uniform_buffer_1[vertex_unnamed_598].w, vertex_uniform_buffer_1[vertex_unnamed_603].z), vertex_unnamed_612 = dot(float3(vertex_unnamed_609, vertex_unnamed_610, vertex_unnamed_611), float3(vertex_unnamed_609, vertex_unnamed_610, vertex_unnamed_611)), vertex_unnamed_622 = 1.0f / mad(vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 23u].z, vertex_unnamed_612, 1.0f), vertex_unnamed_641 = rsqrt(max(vertex_unnamed_612, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_642 = vertex_unnamed_641 * vertex_unnamed_609, vertex_unnamed_643 = vertex_unnamed_641 * vertex_unnamed_610, vertex_unnamed_644 = vertex_unnamed_641 * vertex_unnamed_611, vertex_unnamed_645 = vertex_unnamed_622 * 0.5f, vertex_unnamed_650 = asfloat(((((0.0f != vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[asuint(vertex_unnamed_450) + 23u].w < vertex_unnamed_612) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_645)), vertex_unnamed_654 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_unnamed_642, vertex_unnamed_643, vertex_unnamed_644)), 0.0f), vertex_unnamed_661 = vertex_unnamed_654 * vertex_input_2.x, vertex_unnamed_662 = vertex_unnamed_654 * vertex_input_2.y, vertex_unnamed_663 = vertex_unnamed_654 * vertex_input_2.z, vertex_unnamed_665 = asuint(vertex_unnamed_450) + 7u, vertex_unnamed_671 = vertex_unnamed_661 * vertex_uniform_buffer_1[vertex_unnamed_665].x, vertex_unnamed_672 = vertex_unnamed_662 * vertex_uniform_buffer_1[vertex_unnamed_665].y, vertex_unnamed_673 = vertex_unnamed_663 * vertex_uniform_buffer_1[vertex_unnamed_665].z, vertex_unnamed_674 = vertex_unnamed_650 * vertex_unnamed_671, vertex_unnamed_675 = vertex_unnamed_650 * vertex_unnamed_672, vertex_unnamed_676 = vertex_unnamed_650 * vertex_unnamed_673, vertex_unnamed_449 = vertex_unnamed_448 + min(vertex_unnamed_674, 1.0f), vertex_unnamed_447 = vertex_unnamed_446 + min(vertex_unnamed_675, 1.0f), vertex_unnamed_445 = vertex_unnamed_444 + min(vertex_unnamed_676, 1.0f), vertex_unnamed_444 = vertex_unnamed_445, vertex_unnamed_446 = vertex_unnamed_447, vertex_unnamed_448 = vertex_unnamed_449, vertex_unnamed_450 = asfloat(asuint(vertex_unnamed_450) + 1u))
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_448, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_446, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_444, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_495 = sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))) * vertex_uniform_buffer_4[1u].x;
				precise float vertex_unnamed_496 = (-0.0f) - vertex_unnamed_495;
				precise float vertex_unnamed_498 = vertex_unnamed_495 * vertex_unnamed_496;
				vertex_output_1 = exp2(vertex_unnamed_498);
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_510 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_511 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_544 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_510)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_545 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_511)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_553 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_554 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_555 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_556 = vertex_unnamed_543 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_542, vertex_unnamed_553)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_542, vertex_unnamed_554)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_542, vertex_unnamed_555)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_545, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_544, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_542, vertex_unnamed_556)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_EXP2) && defined(POINT) && !defined(SPOT) && !defined(FOG_LINEAR) && !defined(FOG_EXP)


			#if defined(FOG_EXP2) && defined(SPOT) && !defined(POINT) && !defined(FOG_LINEAR) && !defined(FOG_EXP)
			#define ANY_SHADER_VARIANT_ACTIVE

			float4 _EmisColor;
			int4 unity_VertexLightParams;
			float4 _MainTex_ST;
			float4 unity_LightAtten[8];
			float4 unity_SpotDirection[8];
			float4x4 unity_ObjectToWorld;
			float4x4 unity_WorldToObject;
			float4x4 unity_MatrixV;
			float4 unity_FogParams;

			static float4 vertex_uniform_buffer_0[5];
			static float4 vertex_uniform_buffer_1[39];
			static float4 vertex_uniform_buffer_2[8];
			static float4 vertex_uniform_buffer_3[21];
			static float4 vertex_uniform_buffer_4[2];
			static float4 gl_Position;
			static float3 vertex_input_0;
			static float3 vertex_input_1;
			static float4 vertex_input_2;
			static float3 vertex_input_3;
			static float4 vertex_output_0;
			static float2 vertex_output_1;
			static float vertex_output_1;

			struct Vertex_Stage_Input
			{
				float3 vertex_input_0 : POSITION; // POSITION
				float3 vertex_input_1 : NORMAL; // NORMAL
				float4 vertex_input_2 : COLOR; // COLOR
				float3 vertex_input_3 : TEXCOORD0; // TEXCOORD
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
				precise float vertex_unnamed_59 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_60 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_61 = vertex_uniform_buffer_2[0u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_108 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_109 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_110 = vertex_uniform_buffer_2[1u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_152 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_153 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_154 = vertex_uniform_buffer_2[2u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_197 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].x;
				precise float vertex_unnamed_198 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].y;
				precise float vertex_unnamed_199 = vertex_uniform_buffer_2[3u].y * vertex_uniform_buffer_3[10u].z;
				precise float vertex_unnamed_242 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_243 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_244 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[13u].y;
				precise float vertex_unnamed_290 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_291 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_292 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[14u].y;
				precise float vertex_unnamed_335 = vertex_uniform_buffer_2[5u].x * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_336 = vertex_uniform_buffer_2[5u].y * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_337 = vertex_uniform_buffer_2[5u].z * vertex_uniform_buffer_3[15u].y;
				precise float vertex_unnamed_374 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[1u].x, vertex_unnamed_108))) * vertex_input_0.y;
				precise float vertex_unnamed_375 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[1u].x, vertex_unnamed_109))) * vertex_input_0.y;
				precise float vertex_unnamed_376 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[1u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[1u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[1u].x, vertex_unnamed_110))) * vertex_input_0.y;
				precise float vertex_unnamed_387 = mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[3u].x, vertex_unnamed_197))) + mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[2u].x, vertex_unnamed_152))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].x, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].x, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].x, vertex_uniform_buffer_2[0u].x, vertex_unnamed_59))), vertex_input_0.x, vertex_unnamed_374));
				precise float vertex_unnamed_388 = mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[3u].x, vertex_unnamed_198))) + mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[2u].x, vertex_unnamed_153))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].y, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].y, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].y, vertex_uniform_buffer_2[0u].x, vertex_unnamed_60))), vertex_input_0.x, vertex_unnamed_375));
				precise float vertex_unnamed_389 = mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[3u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[3u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[3u].x, vertex_unnamed_199))) + mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[2u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[2u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[2u].x, vertex_unnamed_154))), vertex_input_0.z, mad(mad(vertex_uniform_buffer_3[12u].z, vertex_uniform_buffer_2[0u].w, mad(vertex_uniform_buffer_3[11u].z, vertex_uniform_buffer_2[0u].z, mad(vertex_uniform_buffer_3[9u].z, vertex_uniform_buffer_2[0u].x, vertex_unnamed_61))), vertex_input_0.x, vertex_unnamed_376));
				float vertex_unnamed_396 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[13u].x, vertex_unnamed_242))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[13u].x, vertex_unnamed_243))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[13u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[13u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[13u].x, vertex_unnamed_244)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_405 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[14u].x, vertex_unnamed_290))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[14u].x, vertex_unnamed_291))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[14u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[14u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[14u].x, vertex_unnamed_292)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_414 = dot(float3(mad(vertex_uniform_buffer_2[7u].x, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].x, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].x, vertex_uniform_buffer_3[15u].x, vertex_unnamed_335))), mad(vertex_uniform_buffer_2[7u].y, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].y, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].y, vertex_uniform_buffer_3[15u].x, vertex_unnamed_336))), mad(vertex_uniform_buffer_2[7u].z, vertex_uniform_buffer_3[15u].w, mad(vertex_uniform_buffer_2[6u].z, vertex_uniform_buffer_3[15u].z, mad(vertex_uniform_buffer_2[4u].z, vertex_uniform_buffer_3[15u].x, vertex_unnamed_337)))), float3(vertex_input_1.x, vertex_input_1.y, vertex_input_1.z));
				float vertex_unnamed_420 = rsqrt(dot(float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414), float3(vertex_unnamed_396, vertex_unnamed_405, vertex_unnamed_414)));
				precise float vertex_unnamed_421 = vertex_unnamed_420 * vertex_unnamed_396;
				precise float vertex_unnamed_422 = vertex_unnamed_420 * vertex_unnamed_405;
				precise float vertex_unnamed_423 = vertex_unnamed_420 * vertex_unnamed_414;
				float vertex_unnamed_443;
				float vertex_unnamed_445;
				float vertex_unnamed_447;
				vertex_unnamed_443 = mad(vertex_input_2.z, vertex_uniform_buffer_3[0u].z, vertex_uniform_buffer_0[2u].z);
				vertex_unnamed_445 = mad(vertex_input_2.y, vertex_uniform_buffer_3[0u].y, vertex_uniform_buffer_0[2u].y);
				vertex_unnamed_447 = mad(vertex_input_2.x, vertex_uniform_buffer_3[0u].x, vertex_uniform_buffer_0[2u].x);
				precise float vertex_unnamed_444;
				precise float vertex_unnamed_446;
				precise float vertex_unnamed_448;
				precise float vertex_unnamed_592;
				precise float vertex_unnamed_593;
				precise float vertex_unnamed_594;
				uint vertex_unnamed_595;
				uint vertex_unnamed_599;
				float vertex_unnamed_605;
				float vertex_unnamed_606;
				float vertex_unnamed_607;
				float vertex_unnamed_608;
				precise float vertex_unnamed_617;
				float vertex_unnamed_638;
				precise float vertex_unnamed_639;
				precise float vertex_unnamed_640;
				precise float vertex_unnamed_641;
				precise float vertex_unnamed_657;
				precise float vertex_unnamed_658;
				precise float vertex_unnamed_663;
				precise float vertex_unnamed_665;
				precise float vertex_unnamed_666;
				float vertex_unnamed_671;
				precise float vertex_unnamed_678;
				precise float vertex_unnamed_679;
				precise float vertex_unnamed_680;
				uint vertex_unnamed_681;
				precise float vertex_unnamed_687;
				precise float vertex_unnamed_688;
				precise float vertex_unnamed_689;
				precise float vertex_unnamed_690;
				precise float vertex_unnamed_691;
				precise float vertex_unnamed_692;
				for (uint vertex_unnamed_449 = 0u; !(int(vertex_unnamed_449) >= int(asuint(vertex_uniform_buffer_0[3u]).x)); vertex_unnamed_592 = (-0.0f) - vertex_unnamed_387, vertex_unnamed_593 = (-0.0f) - vertex_unnamed_388, vertex_unnamed_594 = (-0.0f) - vertex_unnamed_389, vertex_unnamed_595 = vertex_unnamed_449 + 15u, vertex_unnamed_599 = vertex_unnamed_449 + 15u, vertex_unnamed_605 = mad(vertex_unnamed_592, vertex_uniform_buffer_1[vertex_unnamed_595].w, vertex_uniform_buffer_1[vertex_unnamed_599].x), vertex_unnamed_606 = mad(vertex_unnamed_593, vertex_uniform_buffer_1[vertex_unnamed_595].w, vertex_uniform_buffer_1[vertex_unnamed_599].y), vertex_unnamed_607 = mad(vertex_unnamed_594, vertex_uniform_buffer_1[vertex_unnamed_595].w, vertex_uniform_buffer_1[vertex_unnamed_599].z), vertex_unnamed_608 = dot(float3(vertex_unnamed_605, vertex_unnamed_606, vertex_unnamed_607), float3(vertex_unnamed_605, vertex_unnamed_606, vertex_unnamed_607)), vertex_unnamed_617 = 1.0f / mad(vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].z, vertex_unnamed_608, 1.0f), vertex_unnamed_638 = rsqrt(max(vertex_unnamed_608, 9.9999999747524270787835121154785e-07f)), vertex_unnamed_639 = vertex_unnamed_638 * vertex_unnamed_605, vertex_unnamed_640 = vertex_unnamed_638 * vertex_unnamed_606, vertex_unnamed_641 = vertex_unnamed_638 * vertex_unnamed_607, vertex_unnamed_657 = (-0.0f) - vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].x, vertex_unnamed_658 = max(dot(float3(vertex_unnamed_639, vertex_unnamed_640, vertex_unnamed_641), float3(vertex_uniform_buffer_1[vertex_unnamed_449 + 31u].xyz)), 0.0f) + vertex_unnamed_657, vertex_unnamed_663 = vertex_unnamed_658 * vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].y, vertex_unnamed_665 = clamp(vertex_unnamed_663, 0.0f, 1.0f) * asfloat(((((0.0f != vertex_uniform_buffer_1[vertex_unnamed_449 + 15u].w) ? 4294967295u : 0u) & ((vertex_uniform_buffer_1[vertex_unnamed_449 + 23u].w < vertex_unnamed_608) ? 4294967295u : 0u)) != 0u) ? 0u : asuint(vertex_unnamed_617)), vertex_unnamed_666 = vertex_unnamed_665 * 0.5f, vertex_unnamed_671 = max(dot(float3(vertex_unnamed_421, vertex_unnamed_422, vertex_unnamed_423), float3(vertex_unnamed_639, vertex_unnamed_640, vertex_unnamed_641)), 0.0f), vertex_unnamed_678 = vertex_unnamed_671 * vertex_input_2.x, vertex_unnamed_679 = vertex_unnamed_671 * vertex_input_2.y, vertex_unnamed_680 = vertex_unnamed_671 * vertex_input_2.z, vertex_unnamed_681 = vertex_unnamed_449 + 7u, vertex_unnamed_687 = vertex_unnamed_678 * vertex_uniform_buffer_1[vertex_unnamed_681].x, vertex_unnamed_688 = vertex_unnamed_679 * vertex_uniform_buffer_1[vertex_unnamed_681].y, vertex_unnamed_689 = vertex_unnamed_680 * vertex_uniform_buffer_1[vertex_unnamed_681].z, vertex_unnamed_690 = vertex_unnamed_666 * vertex_unnamed_687, vertex_unnamed_691 = vertex_unnamed_666 * vertex_unnamed_688, vertex_unnamed_692 = vertex_unnamed_666 * vertex_unnamed_689, vertex_unnamed_448 = vertex_unnamed_447 + min(vertex_unnamed_690, 1.0f), vertex_unnamed_446 = vertex_unnamed_445 + min(vertex_unnamed_691, 1.0f), vertex_unnamed_444 = vertex_unnamed_443 + min(vertex_unnamed_692, 1.0f), vertex_unnamed_443 = vertex_unnamed_444, vertex_unnamed_445 = vertex_unnamed_446, vertex_unnamed_447 = vertex_unnamed_448, vertex_unnamed_449++)
				{
				}
				vertex_output_0.x = clamp(vertex_unnamed_447, 0.0f, 1.0f);
				vertex_output_0.y = clamp(vertex_unnamed_445, 0.0f, 1.0f);
				vertex_output_0.z = clamp(vertex_unnamed_443, 0.0f, 1.0f);
				vertex_output_0.w = clamp(vertex_input_2.w, 0.0f, 1.0f);
				vertex_output_1.x = mad(vertex_input_3.x, vertex_uniform_buffer_0[4u].x, vertex_uniform_buffer_0[4u].z);
				vertex_output_1.y = mad(vertex_input_3.y, vertex_uniform_buffer_0[4u].y, vertex_uniform_buffer_0[4u].w);
				precise float vertex_unnamed_493 = sqrt(dot(float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389), float3(vertex_unnamed_387, vertex_unnamed_388, vertex_unnamed_389))) * vertex_uniform_buffer_4[1u].x;
				precise float vertex_unnamed_494 = (-0.0f) - vertex_unnamed_493;
				precise float vertex_unnamed_496 = vertex_unnamed_493 * vertex_unnamed_494;
				vertex_output_1 = exp2(vertex_unnamed_496);
				precise float vertex_unnamed_506 = vertex_input_0.y * vertex_uniform_buffer_2[1u].x;
				precise float vertex_unnamed_507 = vertex_input_0.y * vertex_uniform_buffer_2[1u].y;
				precise float vertex_unnamed_508 = vertex_input_0.y * vertex_uniform_buffer_2[1u].z;
				precise float vertex_unnamed_509 = vertex_input_0.y * vertex_uniform_buffer_2[1u].w;
				precise float vertex_unnamed_540 = mad(vertex_uniform_buffer_2[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].x, vertex_input_0.x, vertex_unnamed_506)) + vertex_uniform_buffer_2[3u].x;
				precise float vertex_unnamed_541 = mad(vertex_uniform_buffer_2[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].y, vertex_input_0.x, vertex_unnamed_507)) + vertex_uniform_buffer_2[3u].y;
				precise float vertex_unnamed_542 = mad(vertex_uniform_buffer_2[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].z, vertex_input_0.x, vertex_unnamed_508)) + vertex_uniform_buffer_2[3u].z;
				precise float vertex_unnamed_543 = mad(vertex_uniform_buffer_2[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_2[0u].w, vertex_input_0.x, vertex_unnamed_509)) + vertex_uniform_buffer_2[3u].w;
				precise float vertex_unnamed_551 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].x;
				precise float vertex_unnamed_552 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].y;
				precise float vertex_unnamed_553 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].z;
				precise float vertex_unnamed_554 = vertex_unnamed_541 * vertex_uniform_buffer_3[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_3[20u].x, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].x, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].x, vertex_unnamed_540, vertex_unnamed_551)));
				gl_Position.y = mad(vertex_uniform_buffer_3[20u].y, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].y, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].y, vertex_unnamed_540, vertex_unnamed_552)));
				gl_Position.z = mad(vertex_uniform_buffer_3[20u].z, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].z, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].z, vertex_unnamed_540, vertex_unnamed_553)));
				gl_Position.w = mad(vertex_uniform_buffer_3[20u].w, vertex_unnamed_543, mad(vertex_uniform_buffer_3[19u].w, vertex_unnamed_542, mad(vertex_uniform_buffer_3[17u].w, vertex_unnamed_540, vertex_unnamed_554)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(_EmisColor[0], _EmisColor[1], _EmisColor[2], _EmisColor[3]);

				vertex_uniform_buffer_0[3] = float4(asfloat(unity_VertexLightParams[0]), asfloat(unity_VertexLightParams[1]), asfloat(unity_VertexLightParams[2]), asfloat(unity_VertexLightParams[3]));

				vertex_uniform_buffer_0[4] = float4(_MainTex_ST[0], _MainTex_ST[1], _MainTex_ST[2], _MainTex_ST[3]);

				vertex_uniform_buffer_1[23] = float4(unity_LightAtten[0][0], unity_LightAtten[0][1], unity_LightAtten[0][2], unity_LightAtten[0][3]);
				vertex_uniform_buffer_1[24] = float4(unity_LightAtten[1][0], unity_LightAtten[1][1], unity_LightAtten[1][2], unity_LightAtten[1][3]);
				vertex_uniform_buffer_1[25] = float4(unity_LightAtten[2][0], unity_LightAtten[2][1], unity_LightAtten[2][2], unity_LightAtten[2][3]);
				vertex_uniform_buffer_1[26] = float4(unity_LightAtten[3][0], unity_LightAtten[3][1], unity_LightAtten[3][2], unity_LightAtten[3][3]);
				vertex_uniform_buffer_1[27] = float4(unity_LightAtten[4][0], unity_LightAtten[4][1], unity_LightAtten[4][2], unity_LightAtten[4][3]);
				vertex_uniform_buffer_1[28] = float4(unity_LightAtten[5][0], unity_LightAtten[5][1], unity_LightAtten[5][2], unity_LightAtten[5][3]);
				vertex_uniform_buffer_1[29] = float4(unity_LightAtten[6][0], unity_LightAtten[6][1], unity_LightAtten[6][2], unity_LightAtten[6][3]);
				vertex_uniform_buffer_1[30] = float4(unity_LightAtten[7][0], unity_LightAtten[7][1], unity_LightAtten[7][2], unity_LightAtten[7][3]);

				vertex_uniform_buffer_1[31] = float4(unity_SpotDirection[0][0], unity_SpotDirection[0][1], unity_SpotDirection[0][2], unity_SpotDirection[0][3]);
				vertex_uniform_buffer_1[32] = float4(unity_SpotDirection[1][0], unity_SpotDirection[1][1], unity_SpotDirection[1][2], unity_SpotDirection[1][3]);
				vertex_uniform_buffer_1[33] = float4(unity_SpotDirection[2][0], unity_SpotDirection[2][1], unity_SpotDirection[2][2], unity_SpotDirection[2][3]);
				vertex_uniform_buffer_1[34] = float4(unity_SpotDirection[3][0], unity_SpotDirection[3][1], unity_SpotDirection[3][2], unity_SpotDirection[3][3]);
				vertex_uniform_buffer_1[35] = float4(unity_SpotDirection[4][0], unity_SpotDirection[4][1], unity_SpotDirection[4][2], unity_SpotDirection[4][3]);
				vertex_uniform_buffer_1[36] = float4(unity_SpotDirection[5][0], unity_SpotDirection[5][1], unity_SpotDirection[5][2], unity_SpotDirection[5][3]);
				vertex_uniform_buffer_1[37] = float4(unity_SpotDirection[6][0], unity_SpotDirection[6][1], unity_SpotDirection[6][2], unity_SpotDirection[6][3]);
				vertex_uniform_buffer_1[38] = float4(unity_SpotDirection[7][0], unity_SpotDirection[7][1], unity_SpotDirection[7][2], unity_SpotDirection[7][3]);

				vertex_uniform_buffer_2[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_2[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_2[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_2[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[4] = float4(unity_WorldToObject[0][0], unity_WorldToObject[1][0], unity_WorldToObject[2][0], unity_WorldToObject[3][0]);
				vertex_uniform_buffer_2[5] = float4(unity_WorldToObject[0][1], unity_WorldToObject[1][1], unity_WorldToObject[2][1], unity_WorldToObject[3][1]);
				vertex_uniform_buffer_2[6] = float4(unity_WorldToObject[0][2], unity_WorldToObject[1][2], unity_WorldToObject[2][2], unity_WorldToObject[3][2]);
				vertex_uniform_buffer_2[7] = float4(unity_WorldToObject[0][3], unity_WorldToObject[1][3], unity_WorldToObject[2][3], unity_WorldToObject[3][3]);

				vertex_uniform_buffer_3[9] = float4(unity_MatrixV[0][0], unity_MatrixV[1][0], unity_MatrixV[2][0], unity_MatrixV[3][0]);
				vertex_uniform_buffer_3[10] = float4(unity_MatrixV[0][1], unity_MatrixV[1][1], unity_MatrixV[2][1], unity_MatrixV[3][1]);
				vertex_uniform_buffer_3[11] = float4(unity_MatrixV[0][2], unity_MatrixV[1][2], unity_MatrixV[2][2], unity_MatrixV[3][2]);
				vertex_uniform_buffer_3[12] = float4(unity_MatrixV[0][3], unity_MatrixV[1][3], unity_MatrixV[2][3], unity_MatrixV[3][3]);

				vertex_uniform_buffer_4[1] = float4(unity_FogParams[0], unity_FogParams[1], unity_FogParams[2], unity_FogParams[3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vertex_input_1 = stage_input.vertex_input_1;
				vertex_input_2 = stage_input.vertex_input_2;
				vertex_input_3 = stage_input.vertex_input_3;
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
			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;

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
				float4 fragment_unnamed_39 = _MainTex.Sample(sampler_MainTex, float2(fragment_input_1.x, fragment_input_1.y));
				precise float fragment_unnamed_56 = (-0.0f) - fragment_uniform_buffer_0[0u].x;
				precise float fragment_unnamed_59 = (-0.0f) - fragment_uniform_buffer_0[0u].y;
				precise float fragment_unnamed_61 = (-0.0f) - fragment_uniform_buffer_0[0u].z;
				precise float fragment_unnamed_69 = fragment_unnamed_39.w * fragment_input_0.w;
				fragment_output_0.w = fragment_unnamed_69;
				fragment_output_0.x = mad(fragment_input_1, mad(fragment_unnamed_39.x, fragment_input_0.x, fragment_unnamed_56), fragment_uniform_buffer_0[0u].x);
				fragment_output_0.y = mad(fragment_input_1, mad(fragment_unnamed_39.y, fragment_input_0.y, fragment_unnamed_59), fragment_uniform_buffer_0[0u].y);
				fragment_output_0.z = mad(fragment_input_1, mad(fragment_unnamed_39.z, fragment_input_0.z, fragment_unnamed_61), fragment_uniform_buffer_0[0u].z);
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

			#endif // defined(FOG_EXP2) && defined(SPOT) && !defined(POINT) && !defined(FOG_LINEAR) && !defined(FOG_EXP)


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
