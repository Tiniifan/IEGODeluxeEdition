SPrint("MapScript");

stone_vibration_flag <- 35;

InitMap <- function ()
{
	SPrint("InitMap");

	if (CMND_GET_GAME_SUB_PHASE() < 30000000)
	{
		CMND_SET_MINIMAP_IMAGE("mr01b01_sakura");
	}


	if (CMND_GET_GAME_SUB_PHASE() >= 10020040 && CMND_GET_GAME_SUB_PHASE() <= 10020050)
	{
		CMND_SET_MAP_BGM("M_07");
	}
	else
	{

		if (CMND_GET_GAME_SUB_PHASE() >= 10030010 && CMND_GET_GAME_SUB_PHASE() <= 10030020)
		{
			CMND_SET_MAP_BGM("M_13");
		}
		else
		{

			if (CMND_GET_GAME_SUB_PHASE() >= 10030030 && CMND_GET_GAME_SUB_PHASE() <= 10030040)
			{
				CMND_SET_MAP_BGM("M_36");
			}
			else
			{

				if (CMND_GET_GAME_SUB_PHASE() == 10050020)
				{
					CMND_SET_MAP_BGM("M_36");
				}
			}
		}
	}


	if (CMND_GET_GLOBAL_BIT_FLAG(10) && !CMND_GET_GLOBAL_BIT_FLAG(9))
	{
		CMND_SET_MAP_BGM("M_07");
		CMND_MAP_BGM_OFF();
		ReserveEvent(42010900);
	}
	else
	{

		if (CMND_GET_GLOBAL_BIT_FLAG(58) && !CMND_GET_GLOBAL_BIT_FLAG(12))
		{
			CMND_MAP_BGM_OFF();
			ReserveEvent(42011200);
		}
		else
		{

			if (CMND_GET_GLOBAL_BIT_FLAG(69) && !CMND_GET_GLOBAL_BIT_FLAG(51))
			{

				if (CMND_GET_GLOBAL_BIT_FLAG(70))
				{
					CMND_SET_MAP_BGM("M_23");
					CMND_MAP_BGM_OFF();
				}
				else
				{

					if (CMND_GET_GLOBAL_BIT_FLAG(68) && CMND_GET_GLOBAL_BIT_FLAG(69))
					{
						CMND_MAP_BGM_OFF();
					}
				}

				ReserveEvent(42015100);
			}
			else
			{

				if (CMND_GET_GLOBAL_BIT_FLAG(128) && !CMND_GET_GLOBAL_BIT_FLAG(129))
				{
					ReserveEvent(42023300);
				}
				else
				{

					if (CMND_GET_GLOBAL_BIT_FLAG(129) && !CMND_GET_GLOBAL_BIT_FLAG(201))
					{
						ReserveEvent(42030100);
					}
					else
					{

						if (CMND_GET_GLOBAL_BIT_FLAG(202) && !CMND_GET_GLOBAL_BIT_FLAG(210))
						{
							ReserveEvent(42031000);
						}
						else
						{

							if ((CMND_GET_GLOBAL_BIT_FLAG(1312) || CMND_GET_GLOBAL_BIT_FLAG(1316)) && !CMND_GET_GLOBAL_BIT_FLAG(428))
							{
								ReserveEvent(42051900);
							}
							else
							{

								if (CMND_GET_GLOBAL_BIT_FLAG(730) && !CMND_GET_GLOBAL_BIT_FLAG(729))
								{

									if (GetGameVersion() == GAME_VER_SH && !CMND_GET_GLOBAL_BIT_FLAG(1313))
									{
										ReserveEvent(42200500);
									}
									else
									{
										ReserveEvent(42082100);
									}
								}
								else
								{

									if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(1326) && !CMND_GET_GLOBAL_BIT_FLAG(1324))
									{
										ReserveEvent(42201000);
									}
									else
									{

										if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(823) && !CMND_GET_GLOBAL_BIT_FLAG(1324))
										{
											ReserveEvent(42201000);
										}
										else
										{

											if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(1329) && !CMND_GET_GLOBAL_BIT_FLAG(1327))
											{
												ReserveEvent(42201100);
											}
											else
											{

												if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(1029) && !CMND_GET_GLOBAL_BIT_FLAG(1327))
												{
													ReserveEvent(42201100);
												}
												else
												{

													if (CMND_GET_GLOBAL_BIT_FLAG(839) && !CMND_GET_GLOBAL_BIT_FLAG(836))
													{
														ReserveEvent(42093000);
													}
													else
													{

														if (GetGameVersion() == GAME_VER_SH && CMND_GET_GLOBAL_BIT_FLAG(918) && !CMND_GET_GLOBAL_BIT_FLAG(1314))
														{
															ReserveEvent(42200600);
														}
														else
														{

															if (CMND_GET_GLOBAL_BIT_FLAG(935) && !CMND_GET_GLOBAL_BIT_FLAG(937))
															{
																ReserveEvent(42102800);
															}
															else
															{

																if (CMND_GET_GLOBAL_BIT_FLAG(939) && !CMND_GET_GLOBAL_BIT_FLAG(937))
																{
																	ReserveEvent(42102800);
																}
																else
																{

																	if (CMND_GET_GLOBAL_BIT_FLAG(1026) && !CMND_GET_GLOBAL_BIT_FLAG(1028))
																	{
																		ReserveEvent(42111700);
																	}
																	else
																	{

																		if (CMND_GET_GLOBAL_BIT_FLAG(1103) && !CMND_GET_GLOBAL_BIT_FLAG(1101))
																		{
																			ReserveEvent(42120100);
																		}
																		else
																		{

																			if (CMND_GET_GLOBAL_BIT_FLAG(1108) && !CMND_GET_GLOBAL_BIT_FLAG(1111))
																			{
																				ReserveEvent(42120900);
																			}
																			else
																			{

																				if (CMND_GET_GLOBAL_BIT_FLAG(1124) && !CMND_GET_GLOBAL_BIT_FLAG(1123))
																				{
																					ReserveEvent(42121700);
																				}
																				else
																				{

																					if (CMND_GET_GLOBAL_BIT_FLAG(1123) && !CMND_GET_GLOBAL_BIT_FLAG(1126))
																					{
																						CMND_MAP_BGM_OFF();
																						ReserveEvent(42121800);
																					}
																					else
																					{

																						if (CMND_GET_GLOBAL_BIT_FLAG(1127) && !CMND_GET_GLOBAL_BIT_FLAG(1129))
																						{
																							CMND_MAP_BGM_OFF();
																							ReserveEvent(42122000);
																						}
																						else
																						{

																							if (CMND_GET_GLOBAL_BIT_FLAG(1130) && CMND_GET_GLOBAL_BIT_FLAG(1131) && CMND_GET_GLOBAL_BIT_FLAG(1132) && CMND_GET_GLOBAL_BIT_FLAG(1133) && CMND_GET_GLOBAL_BIT_FLAG(1134) && CMND_GET_GLOBAL_BIT_FLAG(1135) && CMND_GET_GLOBAL_BIT_FLAG(1136) && CMND_GET_GLOBAL_BIT_FLAG(1137) && CMND_GET_GLOBAL_BIT_FLAG(1138) && !CMND_GET_GLOBAL_BIT_FLAG(1139))
																							{
																								ReserveEvent(42123000);
																							}
																							else
																							{

																								if (CMND_GET_GLOBAL_BIT_FLAG(1201) && !CMND_GET_GLOBAL_BIT_FLAG(1203))
																								{
																									ReserveEvent(42130200);
																								}
																							}
																						}
																					}
																				}
																			}
																		}
																	}
																}
															}
														}
													}
												}
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}


	// Raimon vs Dark Emperors: defeat, back in front of the time stone
	if (CMND_GET_TEMP_BIT_FLAG(stone_vibration_flag))
	{
		ReserveEvent(62000013);
	}

};
InitNpc <- function ()
{
	SPrint("InitNpc");
};
SetMapMesh <- function ()
{
	SPrint("SetMapMesh");
	local hMap = CMND_GET_MAP_HANDLE();
	local phase = CMND_GET_GAME_SUB_PHASE();

	if (phase < 10030010)
	{
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.caravan", 0);
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura", 1);
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana", 1);
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana_anim", 1);
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.midori", 0);
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door", 1);
		CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door_koware", 0);
	}
	else
	{

		if (10030010 <= phase && phase <= 10050030)
		{
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.caravan", 0);
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura", 1);
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana", 1);
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana_anim", 1);
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.midori", 0);
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door", 0);
			CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door_koware", 1);
		}
		else
		{

			if (10050030 < phase && phase < 20030020)
			{
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.caravan", 0);
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura", 1);
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana", 1);
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana_anim", 1);
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.midori", 0);
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door", 1);
				CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door_koware", 0);
			}
			else
			{

				if (20030020 <= phase && phase < 20040030)
				{
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.caravan", 1);
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura", 1);
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana", 1);
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana_anim", 1);
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.midori", 0);
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door", 1);
					CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door_koware", 0);
				}
				else
				{

					if (20040030 <= phase && phase < 30000000)
					{
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.caravan", 0);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura", 1);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana", 1);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana_anim", 1);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.midori", 0);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door", 1);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door_koware", 0);
					}
					else
					{
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.caravan", 0);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura", 0);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana", 0);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.sakura_hana_anim", 0);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.midori", 1);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door", 1);
						CMND_SET_MAP_MESH_VISIBLE(hMap, "mr01b01.bushitsu_door_koware", 0);
					}
				}
			}
		}
	}

};

