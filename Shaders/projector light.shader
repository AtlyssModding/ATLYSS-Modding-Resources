Shader "Projector/Light"
{
	Properties
	{
		_Color ("Main Color", Color) = (1,1,1,1)
		_ShadowTex ("Cookie", 2D) = "" {}
		_FalloffTex ("FallOff", 2D) = "" {}
	}
	SubShader
	{
		Pass
		{
			Blend DstColor One
			ColorMask RGB
			ZWrite Off
			Offset -1, -1
			Fog
			{
				Color (0, 0, 0, 1)
				Density [unity_FogDensity]
				Range [unity_FogStart], [unity_FogEnd]
			}
			GpuProgramID 32276

			HLSLPROGRAM

			// https://docs.unity3d.com/Manual/SL-PragmaDirectives.html
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0


			float4x4 unity_Projector;
			float4x4 unity_ProjectorClip;
			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			static float4 vertex_uniform_buffer_0[10];
			static float4 vertex_uniform_buffer_1[4];
			static float4 vertex_uniform_buffer_2[21];
			static float4 gl_Position;
			static float4 vertex_input_0;
			static float4 vertex_output_0;
			static float4 vertex_output_1;

			struct Vertex_Stage_Input
			{
				float4 vertex_input_0 : POSITION; // POSITION
			};

			struct Vertex_Stage_Output
			{
				float4 vertex_output_0 : TEXCOORD; // TEXCOORD
				float4 vertex_output_1 : TEXCOORD1; // TEXCOORD_1
				float4 gl_Position : SV_Position;
			};

			void vert_main()
			{
				precise float vertex_unnamed_42 = vertex_input_0.y * vertex_uniform_buffer_0[3u].x;
				precise float vertex_unnamed_43 = vertex_input_0.y * vertex_uniform_buffer_0[3u].y;
				precise float vertex_unnamed_44 = vertex_input_0.y * vertex_uniform_buffer_0[3u].z;
				precise float vertex_unnamed_45 = vertex_input_0.y * vertex_uniform_buffer_0[3u].w;
				vertex_output_0.x = mad(vertex_uniform_buffer_0[5u].x, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].x, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].x, vertex_input_0.x, vertex_unnamed_42)));
				vertex_output_0.y = mad(vertex_uniform_buffer_0[5u].y, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].y, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].y, vertex_input_0.x, vertex_unnamed_43)));
				vertex_output_0.z = mad(vertex_uniform_buffer_0[5u].z, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].z, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].z, vertex_input_0.x, vertex_unnamed_44)));
				vertex_output_0.w = mad(vertex_uniform_buffer_0[5u].w, vertex_input_0.w, mad(vertex_uniform_buffer_0[4u].w, vertex_input_0.z, mad(vertex_uniform_buffer_0[2u].w, vertex_input_0.x, vertex_unnamed_45)));
				precise float vertex_unnamed_99 = vertex_input_0.y * vertex_uniform_buffer_0[7u].x;
				precise float vertex_unnamed_100 = vertex_input_0.y * vertex_uniform_buffer_0[7u].y;
				precise float vertex_unnamed_101 = vertex_input_0.y * vertex_uniform_buffer_0[7u].z;
				precise float vertex_unnamed_102 = vertex_input_0.y * vertex_uniform_buffer_0[7u].w;
				vertex_output_1.x = mad(vertex_uniform_buffer_0[9u].x, vertex_input_0.w, mad(vertex_uniform_buffer_0[8u].x, vertex_input_0.z, mad(vertex_uniform_buffer_0[6u].x, vertex_input_0.x, vertex_unnamed_99)));
				vertex_output_1.y = mad(vertex_uniform_buffer_0[9u].y, vertex_input_0.w, mad(vertex_uniform_buffer_0[8u].y, vertex_input_0.z, mad(vertex_uniform_buffer_0[6u].y, vertex_input_0.x, vertex_unnamed_100)));
				vertex_output_1.z = mad(vertex_uniform_buffer_0[9u].z, vertex_input_0.w, mad(vertex_uniform_buffer_0[8u].z, vertex_input_0.z, mad(vertex_uniform_buffer_0[6u].z, vertex_input_0.x, vertex_unnamed_101)));
				vertex_output_1.w = mad(vertex_uniform_buffer_0[9u].w, vertex_input_0.w, mad(vertex_uniform_buffer_0[8u].w, vertex_input_0.z, mad(vertex_uniform_buffer_0[6u].w, vertex_input_0.x, vertex_unnamed_102)));
				precise float vertex_unnamed_154 = vertex_input_0.y * vertex_uniform_buffer_1[1u].x;
				precise float vertex_unnamed_155 = vertex_input_0.y * vertex_uniform_buffer_1[1u].y;
				precise float vertex_unnamed_156 = vertex_input_0.y * vertex_uniform_buffer_1[1u].z;
				precise float vertex_unnamed_157 = vertex_input_0.y * vertex_uniform_buffer_1[1u].w;
				precise float vertex_unnamed_188 = mad(vertex_uniform_buffer_1[2u].x, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].x, vertex_input_0.x, vertex_unnamed_154)) + vertex_uniform_buffer_1[3u].x;
				precise float vertex_unnamed_189 = mad(vertex_uniform_buffer_1[2u].y, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].y, vertex_input_0.x, vertex_unnamed_155)) + vertex_uniform_buffer_1[3u].y;
				precise float vertex_unnamed_190 = mad(vertex_uniform_buffer_1[2u].z, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].z, vertex_input_0.x, vertex_unnamed_156)) + vertex_uniform_buffer_1[3u].z;
				precise float vertex_unnamed_191 = mad(vertex_uniform_buffer_1[2u].w, vertex_input_0.z, mad(vertex_uniform_buffer_1[0u].w, vertex_input_0.x, vertex_unnamed_157)) + vertex_uniform_buffer_1[3u].w;
				precise float vertex_unnamed_199 = vertex_unnamed_189 * vertex_uniform_buffer_2[18u].x;
				precise float vertex_unnamed_200 = vertex_unnamed_189 * vertex_uniform_buffer_2[18u].y;
				precise float vertex_unnamed_201 = vertex_unnamed_189 * vertex_uniform_buffer_2[18u].z;
				precise float vertex_unnamed_202 = vertex_unnamed_189 * vertex_uniform_buffer_2[18u].w;
				gl_Position.x = mad(vertex_uniform_buffer_2[20u].x, vertex_unnamed_191, mad(vertex_uniform_buffer_2[19u].x, vertex_unnamed_190, mad(vertex_uniform_buffer_2[17u].x, vertex_unnamed_188, vertex_unnamed_199)));
				gl_Position.y = mad(vertex_uniform_buffer_2[20u].y, vertex_unnamed_191, mad(vertex_uniform_buffer_2[19u].y, vertex_unnamed_190, mad(vertex_uniform_buffer_2[17u].y, vertex_unnamed_188, vertex_unnamed_200)));
				gl_Position.z = mad(vertex_uniform_buffer_2[20u].z, vertex_unnamed_191, mad(vertex_uniform_buffer_2[19u].z, vertex_unnamed_190, mad(vertex_uniform_buffer_2[17u].z, vertex_unnamed_188, vertex_unnamed_201)));
				gl_Position.w = mad(vertex_uniform_buffer_2[20u].w, vertex_unnamed_191, mad(vertex_uniform_buffer_2[19u].w, vertex_unnamed_190, mad(vertex_uniform_buffer_2[17u].w, vertex_unnamed_188, vertex_unnamed_202)));
			}

			Vertex_Stage_Output vert(Vertex_Stage_Input stage_input)
			{
				vertex_uniform_buffer_0[2] = float4(unity_Projector[0][0], unity_Projector[1][0], unity_Projector[2][0], unity_Projector[3][0]);
				vertex_uniform_buffer_0[3] = float4(unity_Projector[0][1], unity_Projector[1][1], unity_Projector[2][1], unity_Projector[3][1]);
				vertex_uniform_buffer_0[4] = float4(unity_Projector[0][2], unity_Projector[1][2], unity_Projector[2][2], unity_Projector[3][2]);
				vertex_uniform_buffer_0[5] = float4(unity_Projector[0][3], unity_Projector[1][3], unity_Projector[2][3], unity_Projector[3][3]);

				vertex_uniform_buffer_0[6] = float4(unity_ProjectorClip[0][0], unity_ProjectorClip[1][0], unity_ProjectorClip[2][0], unity_ProjectorClip[3][0]);
				vertex_uniform_buffer_0[7] = float4(unity_ProjectorClip[0][1], unity_ProjectorClip[1][1], unity_ProjectorClip[2][1], unity_ProjectorClip[3][1]);
				vertex_uniform_buffer_0[8] = float4(unity_ProjectorClip[0][2], unity_ProjectorClip[1][2], unity_ProjectorClip[2][2], unity_ProjectorClip[3][2]);
				vertex_uniform_buffer_0[9] = float4(unity_ProjectorClip[0][3], unity_ProjectorClip[1][3], unity_ProjectorClip[2][3], unity_ProjectorClip[3][3]);

				vertex_uniform_buffer_1[0] = float4(unity_ObjectToWorld[0][0], unity_ObjectToWorld[1][0], unity_ObjectToWorld[2][0], unity_ObjectToWorld[3][0]);
				vertex_uniform_buffer_1[1] = float4(unity_ObjectToWorld[0][1], unity_ObjectToWorld[1][1], unity_ObjectToWorld[2][1], unity_ObjectToWorld[3][1]);
				vertex_uniform_buffer_1[2] = float4(unity_ObjectToWorld[0][2], unity_ObjectToWorld[1][2], unity_ObjectToWorld[2][2], unity_ObjectToWorld[3][2]);
				vertex_uniform_buffer_1[3] = float4(unity_ObjectToWorld[0][3], unity_ObjectToWorld[1][3], unity_ObjectToWorld[2][3], unity_ObjectToWorld[3][3]);

				vertex_uniform_buffer_2[17] = float4(unity_MatrixVP[0][0], unity_MatrixVP[1][0], unity_MatrixVP[2][0], unity_MatrixVP[3][0]);
				vertex_uniform_buffer_2[18] = float4(unity_MatrixVP[0][1], unity_MatrixVP[1][1], unity_MatrixVP[2][1], unity_MatrixVP[3][1]);
				vertex_uniform_buffer_2[19] = float4(unity_MatrixVP[0][2], unity_MatrixVP[1][2], unity_MatrixVP[2][2], unity_MatrixVP[3][2]);
				vertex_uniform_buffer_2[20] = float4(unity_MatrixVP[0][3], unity_MatrixVP[1][3], unity_MatrixVP[2][3], unity_MatrixVP[3][3]);

				vertex_input_0 = stage_input.vertex_input_0;
				vert_main();
				Vertex_Stage_Output stage_output;
				stage_output.gl_Position = gl_Position;
				stage_output.vertex_output_0 = vertex_output_0;
				stage_output.vertex_output_1 = vertex_output_1;
				return stage_output;
			}


			float4 _Color;

			static float4 fragment_uniform_buffer_0[11];
			Texture2D<float4> _ShadowTex;
			Texture2D<float4> _FalloffTex;
			SamplerState sampler_ShadowTex;
			SamplerState sampler_FalloffTex;

			static float4 fragment_input_0;
			static float4 fragment_input_1;
			static float4 fragment_output_0;

			struct Fragment_Stage_Input
			{
				float4 fragment_input_0 : TEXCOORD; // TEXCOORD
				float4 fragment_input_1 : TEXCOORD1; // TEXCOORD_1
			};

			struct Fragment_Stage_Output
			{
				float4 fragment_output_0 : SV_Target0;
			};

			void frag_main()
			{
				precise float fragment_unnamed_41 = fragment_input_1.x / fragment_input_1.w;
				precise float fragment_unnamed_42 = fragment_input_1.y / fragment_input_1.w;
				float4 fragment_unnamed_46 = _FalloffTex.Sample(sampler_FalloffTex, float2(fragment_unnamed_41, fragment_unnamed_42));
				float fragment_unnamed_49 = fragment_unnamed_46.w;
				precise float fragment_unnamed_56 = fragment_input_0.x / fragment_input_0.w;
				precise float fragment_unnamed_57 = fragment_input_0.y / fragment_input_0.w;
				float4 fragment_unnamed_59 = _ShadowTex.Sample(sampler_ShadowTex, float2(fragment_unnamed_56, fragment_unnamed_57));
				precise float fragment_unnamed_72 = fragment_unnamed_59.x * fragment_uniform_buffer_0[10u].x;
				precise float fragment_unnamed_73 = fragment_unnamed_59.y * fragment_uniform_buffer_0[10u].y;
				precise float fragment_unnamed_74 = fragment_unnamed_59.z * fragment_uniform_buffer_0[10u].z;
				precise float fragment_unnamed_75 = (-0.0f) - fragment_unnamed_59.w;
				precise float fragment_unnamed_77 = fragment_unnamed_75 + 1.0f;
				precise float fragment_unnamed_79 = fragment_unnamed_49 * fragment_unnamed_72;
				precise float fragment_unnamed_80 = fragment_unnamed_49 * fragment_unnamed_73;
				precise float fragment_unnamed_81 = fragment_unnamed_49 * fragment_unnamed_74;
				precise float fragment_unnamed_82 = fragment_unnamed_49 * fragment_unnamed_77;
				fragment_output_0.x = fragment_unnamed_79;
				fragment_output_0.y = fragment_unnamed_80;
				fragment_output_0.z = fragment_unnamed_81;
				fragment_output_0.w = fragment_unnamed_82;
			}

			Fragment_Stage_Output frag(Fragment_Stage_Input stage_input)
			{
				fragment_uniform_buffer_0[10] = float4(_Color[0], _Color[1], _Color[2], _Color[3]);

				fragment_input_0 = stage_input.fragment_input_0;
				fragment_input_1 = stage_input.fragment_input_1;
				frag_main();
				Fragment_Stage_Output stage_output;
				stage_output.fragment_output_0 = fragment_output_0;
				return stage_output;
			}


			ENDHLSL
		}
	}
}
