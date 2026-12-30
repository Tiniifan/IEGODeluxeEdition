SPrint("Event \x0083V\x0083\x0087\x0083b\x0083v -- ev43020000");
Event <- function ()
{
	local shop_id = subev_ctx.id;
	local npcHdl = subev_ctx.npc_hdl;
	local mot_name = "\x0097\x00a7\x0082\x00bf01";

	if (npcHdl > 0)
	{
		mot_name = CMND_GET_MOTION_NAME(npcHdl);
		local body_turn = CMND_TALK_START(npcHdl);
		local is_turn = false;

		if (body_turn == 1)
		{
			is_turn = true;
		}

		local ctrlHdl = CMND_GET_CHARA_HANDLE(1, true);
		CMND_CHR_TURN_NORMAL_TALK(ctrlHdl, npcHdl, 0.0, 15.0, true);

		if (is_turn)
		{
			CMND_CHR_TURN_NORMAL_TALK(npcHdl, ctrlHdl, 0.0, 15.0, true);
		}


		while (true)
		{
			local loop_ctrl = CMND_CHR_POS_VAL_IS_MOVING(ctrlHdl);
			local loop_npc = CMND_CHR_POS_VAL_IS_MOVING(npcHdl);

			if (!loop_ctrl)
			{
				CMND_SET_MOTION(ctrlHdl, "\x0097\x00a7\x0082\x00bf01");
			}


			if (!loop_npc)
			{
				CMND_SET_MOTION(npcHdl, mot_name);
			}


			if (!loop_ctrl && !loop_npc)
			{
				break;
			}

			SYS_EVENT_STEP();
			suspend();
		}


		if (body_turn != 0)
		{
			CMND_SET_TALK_MOTION(npcHdl, true);
		}
	}

	local shop_type = 0;

	// Odaiba Station, Mr. Builder's order
	if (shop_id == 27)
	{
		CreateSpeech("tlk_shop0027");
		shop_type = 2;
	}
	else if (shop_id == 1)
	{
		CreateSpeech("tlk_shop0001");
	}
	else
	{

		if (shop_id == 2)
		{
			CreateSpeech("tlk_shop0002");
			shop_type = 1;
		}
		else
		{

			if (shop_id == 3)
			{
				CreateSpeech("tlk_shop0003");
				shop_type = 1;
			}
			else
			{

				if (shop_id == 4)
				{
					CreateSpeech("tlk_shop0004");
				}
				else
				{

					if (shop_id == 5)
					{
						CreateSpeech("tlk_shop0005");
					}
					else
					{

						if (shop_id == 6)
						{
							CreateSpeech("tlk_shop0006");
						}
						else
						{

							if (shop_id == 7)
							{
								CreateSpeech("tlk_shop0007");
								shop_type = 1;
							}
							else
							{

								if (shop_id == 8)
								{
									CreateSpeech("tlk_shop0008");
									shop_type = 2;
								}
								else
								{

									if (shop_id == 9)
									{
										CreateSpeech("tlk_shop0009");
										shop_type = 1;
									}
									else
									{

										if (shop_id == 10)
										{
											CreateSpeech("tlk_shop0010");
											shop_type = 2;
										}
										else
										{

											if (shop_id == 11)
											{
												CreateSpeech("tlk_shop0011");
												shop_type = 1;
											}
											else
											{

												if (shop_id == 12)
												{
													CreateSpeech("tlk_shop0012");
													shop_type = 2;
												}
												else
												{

													if (shop_id == 13)
													{
														CreateSpeech("tlk_shop0013");
														shop_type = 1;
													}
													else
													{

														if (shop_id == 14)
														{
															CreateSpeech("tlk_shop0014");
															shop_type = 2;
														}
														else
														{

															if (shop_id == 15)
															{
																CreateSpeech("tlk_shop0015");
																shop_type = 1;
															}
															else
															{

																if (shop_id == 16)
																{
																	CreateSpeech("tlk_shop0016");
																	shop_type = 2;
																}
																else
																{

																	if (shop_id == 17)
																	{
																		CreateSpeech("tlk_shop0017");
																		shop_type = 1;
																	}
																	else
																	{

																		if (shop_id == 18)
																		{
																			CreateSpeech("tlk_shop0018");
																		}
																		else
																		{

																			if (shop_id == 19)
																			{
																				CreateSpeech("tlk_shop0019");
																				shop_type = 1;
																			}
																			else
																			{

																				if (shop_id == 20)
																				{
																					CreateSpeech("tlk_shop0020");
																					shop_type = 2;
																				}
																				else
																				{

																					if (shop_id == 21)
																					{
																						CreateSpeech("tlk_shop0021");
																						shop_type = 1;
																					}
																					else
																					{

																						if (shop_id == 22)
																						{
																							CreateSpeech("tlk_shop0022");
																							shop_type = 2;
																						}
																						else
																						{

																							if (shop_id == 23)
																							{
																								CreateSpeech("tlk_shop0023");
																								shop_type = 1;
																							}
																							else
																							{

																								if (shop_id == 24)
																								{
																									CreateSpeech("tlk_shop0024");
																									shop_type = 2;
																								}
																								else
																								{

																									if (shop_id == 25)
																									{
																										CreateSpeech("tlk_shop0025");
																										shop_type = 0;
																									}
																									else
																									{

																										if (shop_id == 26)
																										{
																											CreateSpeech("tlk_shop0026");
																											shop_type = 1;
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
		}
	}

	local ret = CMND_MESWIN_GET_SEL();

	if (ret == 0 || ret == 1)
	{

		do
		{
			StartBrightFade(SCREEN_AB, -1.0, 30.0);
			local now_draw_off_bit = CMND_GET_DRAW_OFF_BIT();
			local now_pause_bit = CMND_GET_PAUSE_BIT();
			CMND_SET_DRAW_OFF_BIT(now_draw_off_bit | OFF_RPG_MINIMAP);
			CMND_SET_PAUSE_BIT(now_pause_bit | OFF_RPG_MINIMAP);
			CMND_MAKE_CHILD_MENU_SCENE("ShopMenu", [
				shop_type,
				ret,
				shop_id
			]);
			suspend();

			while (CMND_IS_RUN_CHILD_SCENE())
			{
				suspend();
			}

			CMND_SET_DRAW_OFF_BIT(now_draw_off_bit);
			CMND_SET_PAUSE_BIT(now_pause_bit);
			StartBrightFade(SCREEN_AB, 0.0, 30.0);
			local nextID = "";
			nextID = "tlk_shop" + GetValueToString(shop_id) + "_1";
			CreateSpeech(nextID);
			ret = CMND_MESWIN_GET_SEL();
		}
		while (ret == 0 || ret == 1);
	}


	if (npcHdl > 0)
	{
		CMND_SET_MOTION(npcHdl, mot_name);
		CMND_TALK_END(npcHdl);
	}

};
GetValueToString <- function ( _val )
{
	local str = "";

	if (_val < 1000)
	{
		str += "0";
	}


	if (_val < 100)
	{
		str += "0";
	}


	if (_val < 10)
	{
		str += "0";
	}

	str += _val;
	return str;
};

