skill_ballance <- [
	[
		1.0,
		0.0,
		0.0
	],
	[
		0.80000001,
		0.2,
		0.0
	],
	[
		0.69999999,
		0.2,
		0.1
	]
];
shoot_chain <- [
	1.0,
	1.1,
	1.25,
	1.5
];
DmgPower <- [
	1.0,
	1.0,
	1.0
];
AtkPower <- [
	1.0,
	0.0,
	1.0
];
DmgPowerElement <- 1.2;
ShootPowParam <- [
	[
		0.60000002,
		0.30000001
	],
	[
		0.69999999,
		0.25
	],
	[
		0.80000001,
		0.2
	]
];
PRINT_CALC <- false;
SuccessRateBase <- 0;
RPG_IFLAG_DEBUG_PRINT_BTL_CALC <- 8;
DEBUG_PRINT_CALC <- function ( _print )
{
	local calc = [
		0
	];
	calc[0] = CMND_GET_SYS_IFLAG(RPG_IFLAG_DEBUG_PRINT_BTL_CALC);

	if (calc[0] == 1)
	{
		print(_print);
	}

};
IsTacName <- function ( _skill_name )
{
	local base = _skill_name.slice(2, 3);

	if (base == "t")
	{
		return true;
	}

	return false;
};
MakeTacFileName <- function ( _skill_name )
{
	local fn = "";

	if (_skill_name)
	{
		local str = _skill_name.find("wht");

		if (str != null)
		{
			local base = _skill_name.slice(3, 7);
			fn = "ift" + base;
		}
	}

	return fn;
};
IsCrit <- function(ruck_value) {
    return ruck_value > 1.0;
};
ScBtlCalc_CMDBTL <- function ( _atkid, _defid, _atkavt, _defavt )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMDBTL\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aARG [" + _atkid + "] [" + _defid + "] [" + _atkavt + "] [" + _defavt + "]\n");
	local rslt = [
		false,
		false
	];
	local AtkTeamId = [
		0
	];
	local AtkNum = [
		0
	];
	local AtkParamId = [
		0,
		0,
		0
	];
	local DefNum = [
		0
	];
	local DefParamId = [
		0,
		0,
		0
	];
	local success_rate = [
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(1, AtkTeamId, AtkNum, AtkParamId, DefNum, DefParamId);
	local AtkCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0], AtkCmndParam);
	local DefCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0] ^ 1, DefCmndParam);
	Debug_CmndParamPrint(AtkCmndParam, "ATK");
	Debug_CmndParamPrint(DefCmndParam, "DEF");
	local AtkPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local AtkElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local atkBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, AtkParamId[0], AtkPlayerParam);
	Debug_CharaParamPrint(AtkPlayerParam, "ATK");

	for( local i = 0; i < AtkNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, AtkParamId[i], AtkElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a ATK ATTR [" + AtkElement[i][0] + "]\n");
	}

	atkBaseParam = GetShootLv_RevisionParam(_atkid, 0, AtkPlayerParam, _atkavt, 0);
	local DefPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local DefElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local defBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, DefParamId[0], DefPlayerParam);
	Debug_CharaParamPrint(DefPlayerParam, "DEF");

	for( local i = 0; i < DefNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, DefParamId[i], DefElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a DEF ATTR [" + DefElement[i][0] + "]\n");
	}

	defBaseParam = GetShootLv_RevisionParam(_defid, 0, DefPlayerParam, _defavt, 1);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC SUCCESS\x0081\x009a\n");
	success_rate[0] = CalcSuccessRate(AtkCmndParam, AtkPlayerParam, AtkElement[0], AtkCmndParam[4], AtkParamId[0], AtkTeamId[0], _atkavt);
	rslt[0] = JudgeCmndSuccess(success_rate[0], AtkCmndParam[1]);
	DEBUG_PRINT_CALC("ATK SUCCESS [ " + success_rate[0] + " ] JUDGE [ " + rslt[0] + " ]\n");
	success_rate[1] = CalcSuccessRate(DefCmndParam, DefPlayerParam, DefElement[0], DefCmndParam[4], DefParamId[0], AtkTeamId[0] ^ 1, _defavt);
	rslt[1] = JudgeCmndSuccess(success_rate[1], DefCmndParam[1]);
	DEBUG_PRINT_CALC("DEF SUCCESS [ " + success_rate[1] + " ] JUDGE [ " + rslt[1] + " ]\n");
	local ruck_value = [
		1.0,
		1.0
	];
	ruck_value[0] = GetCritialPer(_atkid, AtkPlayerParam[7], AtkParamId[0]);
	ruck_value[1] = GetCritialPer(_defid, DefPlayerParam[7], DefParamId[0]);
	local power_value = [
		1.0,
		1.0
	];
	power_value[0] = JudgeRate_PowerValue(success_rate[0], AtkCmndParam[1]);
	power_value[1] = JudgeRate_PowerValue(success_rate[1], DefCmndParam[1]);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC POWER\x0081\x009a\n");
	local gp = [
		[
			0
		],
		[
			0
		]
	];
	CMND_BTL_GET_CALC_PARAM(6, AtkParamId[0], gp[0]);
	CMND_BTL_GET_CALC_PARAM(6, DefParamId[0], gp[1]);
	local atk_power = CalcCmndPower(AtkCmndParam, AtkPlayerParam, AtkElement, AtkNum[0], atkBaseParam, AtkParamId[0], AtkTeamId[0], _atkavt);
	local gpDemerit = GetGpDemerit(_atkid, gp[0][0]);
	local AtkKeshinPower = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(8, AtkParamId[0], AtkTeamId[0], AtkKeshinPower);
	DEBUG_PRINT_CALC("\x0081\x009a AtkPower[" + atk_power + "] PowerValue[" + power_value[0] + "] LuckValue[" + ruck_value[0] + "] GpDemerit[" + gpDemerit + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KeshinPower [" + AtkKeshinPower[0] + "]\n");
	atk_power = atk_power * power_value[0] * ruck_value[0] * gpDemerit + AtkKeshinPower[0];
	DEBUG_PRINT_CALC("\x0081\x009a ATK POWER [ " + atk_power + " ]\n");
	local def_power = CalcCmndPower(DefCmndParam, DefPlayerParam, DefElement, DefNum[0], defBaseParam, DefParamId[0], AtkTeamId[0] ^ 1, _defavt);
	gpDemerit = GetGpDemerit(_defid, gp[0][0]);
	local DefKeshinPower = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(8, DefParamId[0], AtkTeamId[0] ^ 1, DefKeshinPower);
	DEBUG_PRINT_CALC("\x0081\x009a DefPower[" + def_power + "] PowerValue[" + power_value[1] + "] LuckValue[" + ruck_value[1] + "] GpDemerit[" + gpDemerit + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KeshinPower [" + DefKeshinPower[0] + "]\n");
	def_power = def_power * power_value[1] * ruck_value[1] * gpDemerit;
	DEBUG_PRINT_CALC("\x0081\x009a DEF POWER [ " + def_power + " ]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC ELEMENT\x0081\x009a\n");
	local def_element_value = 1.0;
	local my_elem = 0;

	if (_defid != 4294967295)
	{
		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT NORMAL\n");
		my_elem = DefElement[0][0];
	}
	else
	{
		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT SKILL\n");
		my_elem = DefCmndParam[3];
	}


	if (_atkid == 4294967295)
	{
		DEBUG_PRINT_CALC("\x0081\x009a SKILL ELEMENT\n");
		local elem = GetElementMerit(my_elem, AtkCmndParam[3]);

		if (elem == 1)
		{
			def_element_value = 1.2;
		}
		else
		{

			if (elem == -1)
			{
				def_element_value = 0.80000001;
			}
		}

		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT[" + my_elem + "] ENEMEY ELEMENT[" + AtkCmndParam[3] + "]\n");
	}
	else
	{
		DEBUG_PRINT_CALC("\x0081\x009a PARTY ELEMENT\n");
		local elem = GetElementMerit(my_elem, AtkElement[0][0]);

		if (elem == 1)
		{
			def_element_value = 1.2;
		}
		else
		{

			if (elem == -1)
			{
				def_element_value = 0.80000001;
			}
		}

		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT[" + my_elem + "] ENEMEY ELEMENT[" + AtkElement[0][0] + "]\n");
	}

	def_power *= def_element_value;
	def_power += DefKeshinPower[0];
	DEBUG_PRINT_CALC("\x0081\x009a DEF ELEMENT VALUE [" + def_element_value + "] DEF POWER[" + def_power + "]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aKEEPER DIVISION\x0081\x009a\n");
	local atkkeeper = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(11, AtkParamId[0], AtkTeamId[0], atkkeeper);
	DEBUG_PRINT_CALC("\x0081\x009a\x0083I\x0083t\x0083F\x0083\x0093\x0083X\x0083L\x0081[\x0083p\x0081[ :" + atkkeeper[0] + "\x0081\x009a\n");

	if (atkkeeper[0] == 1)
	{
		def_power *= 0.5;
		DEBUG_PRINT_CALC("\x0081\x009a \x0083I\x0083t\x0083F\x0083\x0093\x0083X\x0083L\x0081[\x0083p\x0081[\x0095\x00e2\x0090\x00b3\x0082\x00c9\x0082\x00e6\x0082\x00e9\x0095\x00cf\x0089\x00bb : " + def_power + "\n");
	}

	local defkeeper = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(11, DefParamId[0], AtkTeamId[0] ^ 1, defkeeper);
	DEBUG_PRINT_CALC("\x0081\x009a\x0083f\x0083B\x0083t\x0083F\x0083\x0093\x0083X\x0083L\x0081[\x0083p\x0081[ :" + defkeeper[0] + "\x0081\x009a\n");

	if (defkeeper[0] == 1)
	{
		atk_power *= 0.5;
		DEBUG_PRINT_CALC("\x0081\x009a \x0083f\x0083B\x0083t\x0083F\x0083\x0093\x0083X\x0083L\x0081[\x0083p\x0081[\x0095\x00e2\x0090\x00b3\x0082\x00c9\x0082\x00e6\x0082\x00e9\x0095\x00cf\x0089\x00bb : " + atk_power + "\n");
	}

	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC JUDGE\x0081\x009a\n");
	local is_win = false;
	local atkPPsBns = [
		0
	];
	local defPPsBns = [
		0
	];
	local atkPPS = atk_power;
	local defPPS = def_power;
	CMND_BTL_GET_CALC_PARAM(9, atkPPsBns, defPPsBns);
	DEBUG_PRINT_CALC("\x0081\x009aPurpose Bonus\x0081\x009a\n");

	if (atkPPsBns[0])
	{
		defPPS = def_power * 0.69999999;
	}


	if (defPPsBns[0])
	{
		atkPPS = atk_power * 0.69999999;
	}

	DEBUG_PRINT_CALC("\x0081\x009aPPSAtk " + atk_power + " -> " + atkPPS + "\n");
	DEBUG_PRINT_CALC("\x0081\x009aPPSDef " + def_power + " -> " + defPPS + "\n");
	atk_power = atkPPS;
	def_power = defPPS;
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	local rev = CalFinalRevision(AtkTeamId[0], AtkParamId[0], DefParamId[0]);
	atk_power *= rev;
	DEBUG_PRINT_CALC("\x0081\x009aCalFinalRevision: rev[" + rev + "]\x0081\x009a\n");
	local rev2 = CalFinalRevision(AtkTeamId[0] ^ 1, DefParamId[0], AtkParamId[0]);
	def_power *= rev2;
	DEBUG_PRINT_CALC("\x0081\x009aCalFinalRevision: rev2[" + rev2 + "]\x0081\x009a\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");

	if (atk_power > def_power)
	{
		is_win = true;
	}
	else
	{

		if (atk_power < def_power)
		{
			is_win = false;
		}
		else
		{
			local btlrand;
			btlrand = CMND_BTL_GET_RAND(0, 100);

			if (btlrand < 50)
			{
				is_win = true;
			}
			else
			{
				is_win = false;
			}
		}
	}

	DEBUG_PRINT_CALC("\x0081\x009a JUDGE WIN [ " + is_win + " ]\n");
	local faulParam2 = AtkPlayerParam[2];
	local faulParam1 = AtkPlayerParam[1];
	local faulCmdParam = AtkCmndParam[2];

	if (is_win == false)
	{
		faulParam2 = DefPlayerParam[2];
		faulParam1 = DefPlayerParam[1];
		faulCmdParam = DefCmndParam[2];
	}

	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aFAUL JUDGE\x0081\x009a\n");
	local is_faul = false;
	local faul_val0 = CalcFaulCoeffExp(faulParam2);
	local faul_val1 = CalcFaulCoeffExp(faulParam1);
	local faul_last = CalcSkillFaulExp(faulCmdParam, faul_val0, faul_val1);
	local faul_rand = CMND_BTL_GET_RAND(0, 101);

	if (faul_last.tointeger() > faul_rand)
	{
		is_faul = true;
	}

	local flag = CMND_BTL_GET_NOT_FORCE_FAUL_FLAG();
	DEBUG_PRINT_CALC("\x0081\x009a FLAG : " + flag + "\n");

	if (flag)
	{
		is_faul = false;
	}


	if (faulCmdParam == 0)
	{
		is_faul = false;
	}

	DEBUG_PRINT_CALC("\x0081\x009a FAUL VALUE [" + faulCmdParam + "] FAUL_RAND[" + faul_rand + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a FAUL_VAL0  [" + faul_val0 + "] FAUL_VAL1 [" + faul_val1 + "] LAST[" + faul_last + "] IS_FAUL[" + is_faul + "]\n");
	CMND_BTL_SET_RESULT(is_win, atk_power, def_power, is_faul);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMDBTL\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(def_power, 0, power_value[1], IsCrit(ruck_value[1]));
	FillPowerData(atk_power, 1, power_value[0], IsCrit(ruck_value[0]));
};
ScBtlCalc_CMDSHOOT <- function ( _lv, _id, _bAvt )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMDSHOOT\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a ARG[LV][" + _lv + "] ARG[ID][" + _id + "] ARG[AVT][" + _bAvt + "]\n");
	local rslt = false;
	local AtkTeamId = [
		0
	];
	local AtkNum = [
		0
	];
	local AtkParamId = [
		0,
		0,
		0
	];
	local DefNum = [
		0
	];
	local DefParamId = [
		0,
		0,
		0
	];
	local success_rate = 0;
	CMND_BTL_GET_CALC_PARAM(1, AtkTeamId, AtkNum, AtkParamId, DefNum, DefParamId);
	local AtkCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0], AtkCmndParam);
	Debug_CmndParamPrint(AtkCmndParam, "ATK");
	local AtkPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local AtkElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local atkBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, AtkParamId[0], AtkPlayerParam);
	Debug_CharaParamPrint(AtkPlayerParam, "ATK");

	for( local i = 0; i < AtkNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, AtkParamId[i], AtkElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a ATK ATTR [" + AtkElement[i][0] + "]\n");
	}

	atkBaseParam = GetShootLv_RevisionParam(_id, _lv, AtkPlayerParam, _bAvt, 3);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC SUCCESS\x0081\x009a\n");
	success_rate = CalcSuccessRate(AtkCmndParam, AtkPlayerParam, AtkElement[0], AtkCmndParam[4], AtkParamId[0], AtkTeamId[0], _bAvt);
	rslt = JudgeCmndSuccess(success_rate, AtkCmndParam[1]);
	DEBUG_PRINT_CALC("ATK SUCCESS [ " + success_rate + " ] JUDGE [ " + rslt + " ]\n");
	local ruck_value = 1.0;
	ruck_value = GetCritialPer(_id, AtkPlayerParam[7], AtkParamId[0]);
	local power_value = 1.0;
	power_value = JudgeRate_PowerValue(success_rate, AtkCmndParam[1]);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC POWER\x0081\x009a\n");
	local gp = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(6, AtkParamId[0], gp);
	local atk_power = CalcCmndPower(AtkCmndParam, AtkPlayerParam, AtkElement, AtkNum[0], atkBaseParam, AtkParamId[0], AtkTeamId[0], _bAvt);
	local gpDemerit = GetGpDemerit(_id, gp[0]);
	local AtkKeshinPower = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(8, AtkParamId[0], AtkTeamId[0], AtkKeshinPower);
	DEBUG_PRINT_CALC("\x0081\x009a AtkPower[" + atk_power + "] PowerValue[" + power_value + "] LuckValue[" + ruck_value + "] GpDemerit[" + gpDemerit + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KeshinPower [" + AtkKeshinPower[0] + "]\n");
	atk_power = atk_power * power_value * ruck_value * gpDemerit + AtkKeshinPower[0];
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	local rev = CalFinalRevision(AtkTeamId[0], AtkParamId[0], DefParamId[0]);
	DEBUG_PRINT_CALC("\x0081\x009aCalFinalRevision: rev[" + rev + "]\x0081\x009a\n");
	atk_power *= rev;
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a ATK POWER [ " + atk_power + " ]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCHECK MISS\x0081\x009a\n");
	local miss = IsMiss_HeadVolley(_id, _bAvt);
	DEBUG_PRINT_CALC("\x0081\x009a MISS [" + miss + "]\n");
	CMND_BTL_SET_RESULT(true, atk_power, 0, false, miss);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMDSHOOT\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(atk_power, 0, power_value, IsCrit(ruck_value));
	PowerDisplayData.bottomEnabled = false;
};
ScBtlCalc_CMDKEEPER <- function ( _shoot_power, _defid, _avt )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMDKEEPER\x0081\x009a\n");
	local rslt = false;
	local AtkTeamId = [
		0
	];
	local AtkNum = [
		0
	];
	local AtkParamId = [
		0,
		0,
		0
	];
	local DefNum = [
		0
	];
	local DefParamId = [
		0,
		0,
		0
	];
	local success_rate = 0;
	CMND_BTL_GET_CALC_PARAM(1, AtkTeamId, AtkNum, AtkParamId, DefNum, DefParamId);
	local AtkCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0], AtkCmndParam);
	local DefCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0] ^ 1, DefCmndParam);
	Debug_CmndParamPrint(AtkCmndParam, "ATK");
	Debug_CmndParamPrint(DefCmndParam, "DEF");
	local atkid = 1;

	if (AtkCmndParam[0] > 40)
	{
		atkid = -1;
	}

	local AtkPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local AtkElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	CMND_BTL_GET_CALC_PARAM(2, AtkParamId[0], AtkPlayerParam);
	Debug_CharaParamPrint(AtkPlayerParam, "ATK");

	for( local i = 0; i < AtkNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, AtkParamId[i], AtkElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a ATK ATTR [" + AtkElement[i][0] + "]\n");
	}

	local DefPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local DefElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local defBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, DefParamId[0], DefPlayerParam);
	Debug_CharaParamPrint(DefPlayerParam, "DEF");

	for( local i = 0; i < DefNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, DefParamId[i], DefElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a DEF ATTR [" + DefElement[i][0] + "]\n");
	}

	defBaseParam = GetShootLv_RevisionParam(_defid, 0, DefPlayerParam, _avt, 2);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC SUCCESS\x0081\x009a\n");
	success_rate = CalcSuccessRate(DefCmndParam, DefPlayerParam, DefElement[0], DefCmndParam[4], DefParamId[0], AtkTeamId[0] ^ 1, _avt);
	rslt = JudgeCmndSuccess(success_rate, DefCmndParam[1]);
	DEBUG_PRINT_CALC("DEF SUCCESS [ " + success_rate + " ] JUDGE [ " + rslt + " ]\n");
	local ruck_value = 1.0;
	ruck_value = GetCritialPer(_defid, DefPlayerParam[7], DefParamId[0]);
	local power_value = 1.0;
	power_value = JudgeRate_PowerValue(success_rate, DefCmndParam[1]);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC POWER\x0081\x009a\n");
	local gp = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(6, DefParamId[0], gp);
	local def_power = CalcCmndPower(DefCmndParam, DefPlayerParam, DefElement, DefNum[0], defBaseParam, DefParamId[0], AtkTeamId[0] ^ 1, _avt);
	local gpDemerit = GetGpDemerit(_defid, gp);
	local DefKeshinPower = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(8, DefParamId[0], AtkTeamId[0] ^ 1, DefKeshinPower);
	DEBUG_PRINT_CALC("\x0081\x009a DefPower[" + def_power + "] PowerValue[" + power_value + "] LuckValue[" + ruck_value + "] GpDemerit[" + gpDemerit + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a DefKeshinPower [" + DefKeshinPower[0] + "]\n");
	def_power = def_power * power_value * ruck_value * gpDemerit;
	DEBUG_PRINT_CALC("\x0081\x009a DEF POWER [ " + def_power + " ]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC ELEMENT\x0081\x009a\n");
	local def_element_value = 1.0;
	local my_elem = 0;

	if (_defid != 4294967295)
	{
		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT NORMAL\n");
		my_elem = DefElement[0][0];
	}
	else
	{
		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT SKILL\n");
		my_elem = DefCmndParam[3];
	}


	if (atkid == 4294967295)
	{
		DEBUG_PRINT_CALC("\x0081\x009a SKILL ELEMENT\n");
		local elem = GetElementMerit(my_elem, AtkCmndParam[3]);

		if (elem == 1)
		{
			def_element_value = 1.2;
		}
		else
		{

			if (elem == -1)
			{
				def_element_value = 0.80000001;
			}
		}

		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT[" + my_elem + "] ENEMEY ELEMENT[" + AtkCmndParam[3] + "]\n");
	}
	else
	{
		DEBUG_PRINT_CALC("\x0081\x009a PARTY ELEMENT\n");
		local elem = GetElementMerit(my_elem, AtkElement[0][0]);

		if (elem == 1)
		{
			def_element_value = 1.2;
		}
		else
		{

			if (elem == -1)
			{
				def_element_value = 0.80000001;
			}
		}

		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT[" + my_elem + "] ENEMEY ELEMENT[" + AtkElement[0][0] + "]\n");
	}

	def_power *= def_element_value;
	def_power += DefKeshinPower[0];
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	local rev = CalFinalRevision(AtkTeamId[0] ^ 1, DefParamId[0], AtkParamId[0]);
	DEBUG_PRINT_CALC("\x0081\x009aCalFinalRevision: rev[" + rev + "]\x0081\x009a\n");
	def_power *= rev;
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a DEF ELEMENT VALUE [" + def_element_value + "] DEF POWER[" + def_power + "]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC JUDGE\x0081\x009a\n");
	local is_win = false;

	if (_shoot_power < def_power)
	{
		is_win = true;
	}

	DEBUG_PRINT_CALC("\x0081\x009a SHOOT_POWER[" + _shoot_power + "]\n");
	DEBUG_PRINT_CALC("JUDGE WIN [ " + is_win + " ]\n");
	CMND_BTL_SET_RESULT(is_win);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMDKEEPER\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(def_power, 0, power_value, IsCrit(ruck_value));
	FillPowerData(_shoot_power, 1, 1, false);
};
ScBtlCalc_CMDCHAIN <- function ( _max_kick, _max_tec, _max_power, _chain_num, _defid, _avt )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMDCHAIN\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a PARAM KICK [ " + _max_kick + " ] TEC[ " + _max_tec + " ] POWER [ " + _max_power + " ] CHAIN [ " + _chain_num + " ]\n");
	local rslt = false;
	local AtkTeamId = [
		0
	];
	local AtkNum = [
		0
	];
	local AtkParamId = [
		0,
		0,
		0
	];
	local DefNum = [
		0
	];
	local DefParamId = [
		0,
		0,
		0
	];
	local success_rate = 0;
	CMND_BTL_GET_CALC_PARAM(1, AtkTeamId, AtkNum, AtkParamId, DefNum, DefParamId);
	local AtkCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0], AtkCmndParam);
	Debug_CmndParamPrint(AtkCmndParam, "ATK");
	local AtkPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local AtkElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local atkBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, AtkParamId[0], AtkPlayerParam);
	Debug_CharaParamPrint(AtkPlayerParam, "ATK");

	for( local i = 0; i < AtkNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, AtkParamId[i], AtkElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a ATK ATTR [" + AtkElement[i][0] + "]\n");
	}

	atkBaseParam = GetShootLv_RevisionParam(_defid, 0, AtkPlayerParam, _avt, 3);
	DEBUG_PRINT_CALC("BEFORE PARAM KICK [ " + AtkPlayerParam[0] + " ] TEC[ " + AtkPlayerParam[2] + " ] POWER [ " + AtkCmndParam[0] + " ] CHAIN [ " + _chain_num + " ]\n");

	if (AtkPlayerParam[0] <= _max_kick)
	{
		AtkPlayerParam[0] = _max_kick;
	}


	if (AtkPlayerParam[2] <= _max_tec)
	{
		AtkPlayerParam[2] = _max_tec;
	}


	if (AtkCmndParam[0] <= _max_power)
	{
		AtkCmndParam[0] = _max_power;
	}

	AtkPlayerParam[0] *= shoot_chain[_chain_num];
	AtkPlayerParam[2] *= shoot_chain[_chain_num];
	atkBaseParam = GetShootLv_RevisionParam(_defid, 0, AtkPlayerParam, _avt, 3);
	DEBUG_PRINT_CALC("AFTER PARAM KICK [ " + AtkPlayerParam[0] + " ] TEC[ " + AtkPlayerParam[2] + " ] POWER [ " + AtkCmndParam[0] + " ] CHAIN [ " + _chain_num + " ]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC SUCCESS\x0081\x009a\n");
	success_rate = CalcSuccessRate(AtkCmndParam, AtkPlayerParam, AtkElement[0], AtkCmndParam[4], AtkParamId[0], AtkTeamId[0], _avt);
	rslt = JudgeCmndSuccess(success_rate, AtkCmndParam[1]);
	DEBUG_PRINT_CALC("ATK SUCCESS [ " + success_rate + " ] JUDGE [ " + rslt + " ]\n");
	local ruck_value = 1.0;
	ruck_value = GetCritialPer(_defid, AtkPlayerParam[7], AtkParamId[0]);
	local power_value = 1.0;
	power_value = JudgeRate_PowerValue(success_rate, AtkCmndParam[1]);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC POWER\x0081\x009a\n");
	local gp = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(6, AtkParamId[0], gp);
	local atk_power = CalcCmndPower(AtkCmndParam, AtkPlayerParam, AtkElement, AtkNum[0], atkBaseParam, AtkParamId[0], AtkTeamId[0]);
	local gpDemerit = GetGpDemerit(_defid, gp[0]);
	local AtkKeshinPower = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(8, AtkParamId[0], AtkTeamId[0], AtkKeshinPower);
	DEBUG_PRINT_CALC("\x0081\x009a AtkPower[" + atk_power + "] PowerValue[" + power_value + "] LuckValue[" + ruck_value + "] GpDemerit[" + gpDemerit + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KeshinPower [" + AtkKeshinPower[0] + "]\n");
	atk_power = atk_power * power_value * ruck_value * gpDemerit + AtkKeshinPower[0];
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	local rev = CalFinalRevision(AtkTeamId[0], AtkParamId[0], DefParamId[0]);
	DEBUG_PRINT_CALC("\x0081\x009aCalFinalRevision: rev[" + rev + "]\x0081\x009a\n");
	atk_power *= rev;
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a ATK POWER [ " + atk_power + " ]\n");
	CMND_BTL_SET_RESULT(true, atk_power, 0);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMDCHAIN\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(atk_power * shoot_chain[_chain_num], 0, power_value, IsCrit(ruck_value));
	PowerDisplayData.bottomEnabled = false;
};
ScBtlCalc_CMDBLOCK <- function ( _shoot_power, _defid, _avt )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMDBLOCK\x0081\x009a\n");
	DEBUG_PRINT_CALC("CHAIN POWER [ " + _shoot_power + " ]\n");
	local rslt = false;
	local AtkTeamId = [
		0
	];
	local AtkNum = [
		0
	];
	local AtkParamId = [
		0,
		0,
		0
	];
	local DefNum = [
		0
	];
	local DefParamId = [
		0,
		0,
		0
	];
	local success_rate = 0;
	CMND_BTL_GET_CALC_PARAM(1, AtkTeamId, AtkNum, AtkParamId, DefNum, DefParamId);
	local AtkCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0], AtkCmndParam);
	local DefCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0] ^ 1, DefCmndParam);
	Debug_CmndParamPrint(AtkCmndParam, "ATK");
	Debug_CmndParamPrint(DefCmndParam, "DEF");
	local atkid = 1;

	if (AtkCmndParam[0] > 40)
	{
		atkid = -1;
	}

	local AtkPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local AtkElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	CMND_BTL_GET_CALC_PARAM(2, AtkParamId[0], AtkPlayerParam);
	Debug_CharaParamPrint(AtkPlayerParam, "ATK");

	for( local i = 0; i < AtkNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, AtkParamId[i], AtkElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a ATK ATTR [" + AtkElement[i][0] + "]\n");
	}

	local DefPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local DefElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local defBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, DefParamId[0], DefPlayerParam);
	Debug_CharaParamPrint(DefPlayerParam, "DEF");

	for( local i = 0; i < DefNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, DefParamId[i], DefElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a DEF ATTR [" + DefElement[i][0] + "]\n");
	}

	defBaseParam = GetShootLv_RevisionParam(_defid, 0, DefPlayerParam, _avt, 1);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC SUCCESS\x0081\x009a\n");
	success_rate = CalcSuccessRate(DefCmndParam, DefPlayerParam, DefElement[0], DefCmndParam[4], DefParamId[0], AtkTeamId[0] ^ 1, _avt);
	rslt = JudgeCmndSuccess(success_rate, DefCmndParam[1]);
	DEBUG_PRINT_CALC("DEF SUCCESS [ " + success_rate + " ] JUDGE [ " + rslt + " ]\n");
	local ruck_value = 1.0;
	ruck_value = GetCritialPer(_defid, DefPlayerParam[7], DefParamId[0]);
	local power_value = 1.0;
	power_value = JudgeRate_PowerValue(success_rate, DefCmndParam[1]);
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC POWER\x0081\x009a\n");
	local gp = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(6, DefParamId[0], gp);
	local def_power = CalcCmndPower(DefCmndParam, DefPlayerParam, DefElement, DefNum[0], defBaseParam, DefParamId[0], AtkTeamId[0] ^ 1);
	local gpDemerit = GetGpDemerit(_defid, gp);
	local DefKeshinPower = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(8, DefParamId[0], AtkTeamId[0] ^ 1, DefKeshinPower);
	DEBUG_PRINT_CALC("\x0081\x009a DefPower[" + def_power + "] PowerValue[" + power_value + "] LuckValue[" + ruck_value + "] GpDemerit[" + gpDemerit + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KeshinPower [" + DefKeshinPower[0] + "]\n");
	def_power = def_power * power_value * ruck_value * gpDemerit;
	DEBUG_PRINT_CALC("\x0081\x009a DEF POWER [ " + def_power + " ]\n");
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCALC ELEMENT\x0081\x009a\n");
	local def_element_value = 1.0;
	local my_elem = 0;
	DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT SKILL\n");
	my_elem = DefCmndParam[3];

	if (atkid == 4294967295)
	{
		DEBUG_PRINT_CALC("\x0081\x009a SKILL ELEMENT\n");
		local elem = GetElementMerit(my_elem, AtkCmndParam[3]);

		if (elem == 1)
		{
			def_element_value = 1.2;
		}
		else
		{

			if (elem == -1)
			{
				def_element_value = 0.80000001;
			}
		}

		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT[" + my_elem + "] ENEMEY ELEMENT[" + AtkCmndParam[3] + "]\n");
	}
	else
	{
		DEBUG_PRINT_CALC("\x0081\x009a PARTY ELEMENT\n");
		local enemy_element = [
			0
		];
		CMND_BTL_GET_CALC_PARAM(7, enemy_element);
		local elem = GetElementMerit(my_elem, enemy_element[0]);

		if (elem == 1)
		{
			def_element_value = 1.2;
		}
		else
		{

			if (elem == -1)
			{
				def_element_value = 0.80000001;
			}
		}

		DEBUG_PRINT_CALC("\x0081\x009a MY ELEMENT[" + my_elem + "] ENEMEY ELEMENT[" + enemy_element[0] + "]\n");
	}

	def_power *= def_element_value;
	def_power += DefKeshinPower[0];
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	local rev = CalFinalRevision(AtkTeamId[0] ^ 1, DefParamId[0], AtkParamId[0]);
	DEBUG_PRINT_CALC("\x0081\x009aCalFinalRevision: rev[" + rev + "]\x0081\x009a\n");
	def_power *= rev;
	DEBUG_PRINT_CALC("\n\x0081\x009a///////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a DEF ELEMENT VALUE [" + def_element_value + "] DEF POWER[" + def_power + "]\n");
	local is_win = true;
	local shoot_power = _shoot_power - def_power;

	if (shoot_power < 0)
	{
		shoot_power = 0;
	}
	else
	{
		shoot_power = _shoot_power - def_power * 0.5;
	}


	if (rslt == false)
	{
		is_win = false;
	}

	DEBUG_PRINT_CALC("\x0081\x009a BLOCK RESULT [ " + is_win + " ] SHOOT POWER [ " + shoot_power + " ]\n");
	CMND_BTL_SET_RESULT(is_win, shoot_power, def_power);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMDBLOCK\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(def_power, 0, power_value, IsCrit(ruck_value));
	FillPowerData(shoot_power, 1, 1, false);
};
ScBtlCalc_CMDKESHIN <- function ( _bSkillAtk, _cmndAtk, _bSkillDef, _cmndDef )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMDKESHIN\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a ARG 0[" + _bSkillAtk + "] ARG 1[" + _cmndAtk + "] ARG 2[" + _bSkillDef + "] ARG 3[" + _cmndDef + "]\n");
	local atk_rslt = false;
	local prioCheck = false;
	local prioAtk = GetCmndPriority(true, _bSkillAtk, _cmndAtk);
	local prioDef = GetCmndPriority(false, _bSkillDef, _cmndDef);
	DEBUG_PRINT_CALC("\x0081\x009a PRIORITY ATK[" + prioAtk + "] DEF[" + prioDef + "]\n");

	if (prioAtk != prioDef)
	{
		prioCheck = true;

		if (prioAtk < prioDef)
		{
			atk_rslt = true;
		}
	}

	DEBUG_PRINT_CALC("\x0081\x009a PRIORITY CHECK [" + prioCheck + "]\n");
	local AtkTeamId = [
		0
	];
	local AtkNum = [
		0
	];
	local AtkParamId = [
		0,
		0,
		0
	];
	local DefNum = [
		0
	];
	local DefParamId = [
		0,
		0,
		0
	];
	local success_rate = [
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(1, AtkTeamId, AtkNum, AtkParamId, DefNum, DefParamId);
	local AtkCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0], AtkCmndParam);
	local DefCmndParam = [
		0,
		0,
		0,
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(3, AtkTeamId[0] ^ 1, DefCmndParam);
	Debug_CmndParamPrint(AtkCmndParam, "ATK");
	Debug_CmndParamPrint(DefCmndParam, "DEF");
	local AtkPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local AtkElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local atkBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, AtkParamId[0], AtkPlayerParam);
	Debug_CharaParamPrint(AtkPlayerParam, "ATK");

	for( local i = 0; i < AtkNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, AtkParamId[i], AtkElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a ATK ATTR [" + AtkElement[i][0] + "]\n");
	}

	atkBaseParam = GetShootLv_RevisionParam(_cmndAtk, 0, AtkPlayerParam, true, 0);
	local DefPlayerParam = [
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0
	];
	local DefElement = [
		[
			5
		],
		[
			5
		],
		[
			5
		]
	];
	local defBaseParam = 0.0;
	CMND_BTL_GET_CALC_PARAM(2, DefParamId[0], DefPlayerParam);
	Debug_CharaParamPrint(DefPlayerParam, "DEF");

	for( local i = 0; i < DefNum[0]; i++ )
	{
		CMND_BTL_GET_CALC_PARAM(4, DefParamId[i], DefElement[i]);
		DEBUG_PRINT_CALC("\x0081\x009a DEF ATTR [" + DefElement[i][0] + "]\n");
	}

	defBaseParam = GetShootLv_RevisionParam(_cmndDef, 0, DefPlayerParam, true, 1);

	if (prioCheck == false)
	{
		local rslt = [
			false,
			false
		];
		success_rate[0] = CalcSuccessRate(AtkCmndParam, AtkPlayerParam, AtkElement[0], AtkCmndParam[4], AtkParamId[0], AtkTeamId[0], true);
		rslt[0] = JudgeCmndSuccess(success_rate[0], AtkCmndParam[1]);
		DEBUG_PRINT_CALC("ATK SUCCESS [ " + success_rate[0] + " ] JUDGE [ " + rslt[0] + " ]\n");
		success_rate[1] = CalcSuccessRate(DefCmndParam, DefPlayerParam, DefElement[0], DefCmndParam[4], DefParamId[0], AtkTeamId[0] ^ 1, true);
		rslt[1] = JudgeCmndSuccess(success_rate[1], DefCmndParam[1]);
		DEBUG_PRINT_CALC("DEF SUCCESS [ " + success_rate[1] + " ] JUDGE [ " + rslt[1] + " ]\n");
		local ruck_value = [
			1.0,
			1.0
		];
		ruck_value[0] = GetCritialPer(_cmndAtk, AtkPlayerParam[7], AtkParamId[0]);
		ruck_value[1] = GetCritialPer(_cmndDef, DefPlayerParam[7], DefParamId[0]);
		local power_value = [
			1.0,
			1.0
		];
		power_value[0] = JudgeRate_PowerValue(success_rate[0], AtkCmndParam[1]);
		power_value[1] = JudgeRate_PowerValue(success_rate[1], DefCmndParam[1]);
		DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
		DEBUG_PRINT_CALC("\x0081\x009aCALC POWER\x0081\x009a\n");
		local gp = [
			[
				0
			],
			[
				0
			]
		];
		CMND_BTL_GET_CALC_PARAM(6, AtkParamId[0], gp[0]);
		CMND_BTL_GET_CALC_PARAM(6, DefParamId[0], gp[1]);
		local atk_power = CalcCmndPower(AtkCmndParam, AtkPlayerParam, AtkElement, AtkNum[0], atkBaseParam, AtkParamId[0], AtkTeamId[0], true);
		local gpDemerit = GetGpDemerit(AtkParamId[0], gp[0][0]);
		DEBUG_PRINT_CALC("\x0081\x009a AtkPower[" + atk_power + "] PowerValue[" + power_value[0] + "] LuckValue[" + ruck_value[0] + "] GpDemerit[" + gpDemerit + "]\n");
		atk_power = atk_power * power_value[0] * ruck_value[0] * gpDemerit;
		DEBUG_PRINT_CALC("\x0081\x009a ATK POWER [ " + atk_power + " ]\n");
		local def_power = CalcCmndPower(DefCmndParam, DefPlayerParam, DefElement, DefNum[0], defBaseParam, DefParamId[0], AtkTeamId[0] ^ 1, true);
		gpDemerit = GetGpDemerit(DefParamId[0], gp[0][0]);
		DEBUG_PRINT_CALC("\x0081\x009a DefPower[" + def_power + "] PowerValue[" + power_value[1] + "] LuckValue[" + ruck_value[1] + "] GpDemerit[" + gpDemerit + "]\n");
		def_power = def_power * power_value[1] * ruck_value[1] * gpDemerit;
		DEBUG_PRINT_CALC("\x0081\x009a DEF POWER [ " + def_power + " ]\n");

		if (atk_power > def_power)
		{
			atk_rslt = true;
		}
	}

	DEBUG_PRINT_CALC("\x0081\x009a RESULT [" + atk_rslt + "]\n");
	local atk_prm = [
		0,
		0
	];
	local def_prm = [
		0,
		0
	];
	CMND_BTL_GET_CALC_PARAM(5, AtkParamId[0], AtkTeamId[0], atk_prm);
	CMND_BTL_GET_CALC_PARAM(5, DefParamId[0], AtkTeamId[0] ^ 1, def_prm);
	DEBUG_PRINT_CALC("\x0081\x009a KSN PARAM ATK ATK[" + atk_prm[0] + "] ELEM[" + atk_prm[1] + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KSN PARAM DEF ATK[" + def_prm[0] + "] ELEM[" + def_prm[1] + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KSN CMND POW[" + GetCmndAtkPower(prioDef) + "] DMG_POW[" + GetCmndDmgPower(prioAtk) + "] ELEM[" + GetDmgPowerForElement(atk_prm[1], def_prm[1]) + "]\n");
	DEBUG_PRINT_CALC("\x0081\x009a KSN CMND POW[" + GetCmndAtkPower(prioAtk) + "] DMG_POW[" + GetCmndDmgPower(prioDef) + "] ELEM[" + GetDmgPowerForElement(def_prm[1], atk_prm[1]) + "]\n");
	local atk_kp_dmg = def_prm[0] * GetCmndAtkPower(prioDef) * GetCmndDmgPower(prioAtk) * GetDmgPowerForElement(atk_prm[1], def_prm[1]);
	local def_kp_dmg = atk_prm[0] * GetCmndAtkPower(prioAtk) * GetCmndDmgPower(prioDef) * GetDmgPowerForElement(def_prm[1], atk_prm[1]);
	DEBUG_PRINT_CALC("\x0081\x009a KP DAMAGE  ATK[" + atk_kp_dmg + "] DEF[" + def_kp_dmg + "]\n");
	CMND_BTL_SET_RESULT(atk_rslt, atk_kp_dmg, def_kp_dmg, false);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMDKESHIN\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(def_power, 0, power_value[1], IsCrit(ruck_value[1]));
	FillPowerData(atk_power, 1, power_value[0], IsCrit(ruck_value[0]));
};
ScBtlCalc_CMD_TACTICS <- function ( _valAtk, _valDef )
{
	DEBUG_PRINT_CALC("\n\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction Start: ScBtlCalc_CMD_TACTICS\x0081\x009a\n");
	local is_win = _valAtk > _valDef;
	DEBUG_PRINT_CALC("\x0081\x009a ATK POWER[" + _valAtk + "] DEF POWER[" + _valDef + "]\n");
	CMND_BTL_SET_RESULT(is_win);
	DEBUG_PRINT_CALC("\x0081\x009aCallFunction End: ScBtlCalc_CMD_TACTICS\x0081\x009a\n");
	DEBUG_PRINT_CALC("\x0081\x009a/////////////////////////////////////////////////////////////////////////////\x0081\x009a\n\n");

	FillPowerData(_valDef, 0, 1, false);
	FillPowerData(_valAtk, 1, 1, false);
};
CalcSuccessRate <- function ( _cmndParam, _playerParam, _attr, _exec_num, _playerID, _teamID, _avt )
{
	local success_rate = 0;
	local base_success = CalcSuccessRateExp(_playerParam[2]);
	local element_plus = GetElementRevision(_attr[0], _cmndParam[3]);
	local num = [
		0
	];
	CMND_BTL_GET_SKILL_EFFECTIVE(_teamID, _playerID, SKILL_EFF_IGNORE_EFFECTIVE, 0, num);

	if (num[0])
	{
		element_plus = 0;
		DEBUG_PRINT_CALC("\x0081\x009a SKILL IGNORE\n");
	}

	local coeff = 1.0;

	if (_exec_num == 1)
	{
		coeff = 1.0;
	}
	else
	{

		if (_exec_num == 2)
		{
			coeff = 0.89999998;
		}
		else
		{

			if (_exec_num == 3)
			{
				coeff = 0.80000001;
			}
		}
	}

	success_rate = (SuccessRateBase + base_success + element_plus) * coeff;
	local num = 0;
	local suc_val = 0;
	CMND_BTL_GET_SKILL_EFFECTIVE(_teamID, _playerID, 41, 0, num);

	if (num == 0)
	{
		suc_val = 20;
		DEBUG_PRINT_CALC("\x0081\x009a SUC SKILL \n");
	}

	success_rate += suc_val;

	DEBUG_PRINT_CALC("\x0081\x009a SuccessExp BASE[" + base_success + "] ELEMENT[" + element_plus + "] COEFF[" + coeff + "]\n");
	return success_rate.tointeger();
};
SKILL_EFF_PLUS_EFFECTIVE <- 21;
SKILL_EFF_IGNORE_EFFECTIVE <- 22;
SKILL_EFF_PARAM <- [
	0,
	10,
	20
];
GetSkillElement <- function ( _cmndParam, _PlayerId, _TeamId, _adv )
{
	local value = _adv;
	local bSkill = false;

	if (_cmndParam[0] > 40)
	{
		bSkill = true;
	}

	local num = [
		0
	];
	CMND_BTL_GET_SKILL_EFFECTIVE(_TeamId, _PlayerId, SKILL_EFF_IGNORE_EFFECTIVE, 0, num);

	if (num[0])
	{
		DEBUG_PRINT_CALC("\x0081\x009a SKILL IGNORE\n");
		return 0;
	}


	if (_adv > 0)
	{
		CMND_BTL_GET_PLY_SKILL_EFFECTIVE(_TeamId, _PlayerId, SKILL_EFF_PLUS_EFFECTIVE, 0, num);
		value += SKILL_EFF_PARAM[num[0]];
		DEBUG_PRINT_CALC("\x0081\x009a SKILL ADVANTAGE [" + value + "]\n");
	}


	if (bSkill)
	{
		CMND_BTL_GET_PLY_SKILL_EFFECTIVE(_TeamId, _PlayerId, SKILL_EFF_PLUS_EFFECTIVE, _cmndParam[3], num);
		value += SKILL_EFF_PARAM[num[0]];
		local skill_val = 0;

		if (_cmndParam[3] == 1)
		{
			skill_val = 58;
			DEBUG_PRINT_CALC("\x0081\x009a \x0095\x0097\n");
		}


		if (_cmndParam[3] == 2)
		{
			skill_val = 59;
			DEBUG_PRINT_CALC("\x0081\x009a \x0097\x00d1\n");
		}


		if (_cmndParam[3] == 3)
		{
			skill_val = 60;
			DEBUG_PRINT_CALC("\x0081\x009a \x0089\x00ce\n");
		}


		if (_cmndParam[3] == 4)
		{
			skill_val = 61;
			DEBUG_PRINT_CALC("\x0081\x009a \x008eR\n");
		}


		if (_cmndParam[3] == 5)
		{
			skill_val = 62;
			DEBUG_PRINT_CALC("\x0081\x009a \x0096\x00b3\n");
		}

		DEBUG_PRINT_CALC("\x0081\x009a SKILL ELEMENT " + skill_val + "\n");
		CMND_BTL_GET_KSN_SKILL_EFFECTIVE(_TeamId, skill_val, num);

		if (num[0] >= 1)
		{
			value += 20;
			DEBUG_PRINT_CALC("\x0081\x009a\x008f\x00e3\x008f\x00b8\n");
		}

		DEBUG_PRINT_CALC("\x0081\x009a SKILL CMND [" + value + "]\n");
	}

	return value;
};
SKILL_EFF_CONS_UP_TP <- 12;
SKILL_EFF_CONS_GP <- 13;
SKILL_EFF_CONS_UP_TP_VALUE <- 1.2;
SKILL_EFF_CONS_GP_VALUE <- 1.2;
GetSkillConsUpTP <- function ( _PlayerId, _TeamId, _hasAvt )
{
	local num = [
		0
	];
	CMND_BTL_GET_SKILL_EFFECTIVE(_TeamId, _PlayerId, SKILL_EFF_CONS_UP_TP, 0, num);
	DEBUG_PRINT_CALC("\x0081\x009a GetSkillConsUpTp[\x0082\x00bf\x0082\x00e5\x0082\x00a4\x0082\x00ed\x0082\x00b4\x0081I] : " + num[0] + "\n");

	if (num[0] && !_hasAvt)
	{
		DEBUG_PRINT_CALC("\x0081\x009a SKILL CONS UP TP\n");
		return SKILL_EFF_CONS_UP_TP_VALUE;
	}

	CMND_BTL_GET_SKILL_EFFECTIVE(_TeamId, _PlayerId, SKILL_EFF_CONS_GP, 0, num);
	DEBUG_PRINT_CALC("\x0081\x009a GetSkillConsUpTp[\x0082\x00b1\x0082\x00f1\x0082\x00b5\x0082\x00f1\x0081I] : " + num[0] + "\n");

	if (num[0] && !_hasAvt)
	{
		DEBUG_PRINT_CALC("\x0081\x009aSKILL EFF CONS GP VALUEP\n");
		return SKILL_EFF_CONS_GP_VALUE;
	}

	return 1.0;
};
CalcCmndPower <- function ( _cmndParam, _playerParam, _attr, _exec_num, _power, _playerID, _teamID, _hasAvt = false )
{
	local cmndPower = 0;
	local power_base = CalcCmndPowerExp(_power, _cmndParam[0]);
	local element_plus = GetElementRevision(_attr[0][0], _cmndParam[3]);
	element_plus = GetSkillElement(_cmndParam, _playerID, _teamID, element_plus);
	local skill_power = GetSkillConsUpTP(_playerID, _teamID, _hasAvt);
	local num_rev = 1.0;

	if (_exec_num == 1)
	{
		num_rev = 1.0;
	}
	else
	{

		if (_exec_num == 2)
		{
			num_rev = 1.25;
		}
		else
		{

			if (_exec_num == 3)
			{
				num_rev = 1.5;
			}
		}
	}

	local elem_same_num = 1;
	local party_elem_rev = 0;

	for( local i = 0; i < _exec_num - 1; i++ )
	{

		if (_attr[0][0] == _attr[i + 1][0])
		{
			elem_same_num += 1;
		}
	}


	if (elem_same_num == 2)
	{
		party_elem_rev = 5;
	}


	if (elem_same_num == 3)
	{
		party_elem_rev = 10;
	}

	cmndPower = power_base * num_rev + element_plus + party_elem_rev;
	cmndPower *= skill_power;
	DEBUG_PRINT_CALC("\x0081\x009a CMNDPOWER [" + cmndPower + "] BASE[" + power_base + "] COEFF[" + num_rev + "] PARTY_REV[" + party_elem_rev + "]\n");
	return cmndPower.tointeger();
};
CalcBaseParam <- function ( _kind, _playerParam, _num, _baseParam )
{

	if (_kind == 0)
	{
		_baseParam = CalcAtkParamBase(_playerParam[1], _playerParam[2]);
		DEBUG_PRINT_CALC("\x0081\x009a BaseParam [" + i + "][" + _baseParam + "] DRIBBLE[" + _playerParam[1] + "] TECHNICAL[" + _playerParam[2] + "]\n");
	}
	else
	{

		if (_kind == 1)
		{
			_baseParam = CalcDefParamBase(_playerParam[3], _playerParam[2]);
			DEBUG_PRINT_CALC("\x0081\x009a BaseParam [" + i + "][" + _baseParam + "] BLOCK[" + _playerParam[3] + "] TECHNICAL[" + _playerParam[2] + "]\n");
		}
		else
		{

			if (_kind == 2)
			{
				_baseParam = CalcKepParamBase(_playerParam[6], _playerParam[2]);
				DEBUG_PRINT_CALC("\x0081\x009a BaseParam [" + i + "][" + _baseParam + "] CATCH[" + _playerParam[6] + "] TECHNICAL[" + _playerParam[2] + "]\n");
			}
		}
	}

};
CalcShootBaseParam <- function ( _kind, _playerParam, _num, _baseParam, _chn )
{
	local i = 0;

	while (i < _num)
	{
		_baseParam[i] = CalcChnParamBase(_playerParam[i][0], _playerParam[i][2], _chn);
		DEBUG_PRINT_CALC("\x0081\x009a BaseParam [" + i + "][" + _baseParam[i] + "] KICK[" + _playerParam[i][0] + "] TECHNICAL[" + _playerParam[i][2] + "]\n");
		i++;
	}

};
JUDGE_CMND_SUCCESS_RAND <- 51;
JudgeCmndSuccess <- function ( _rate, _skillDif )
{
	local ret = false;
	local randVal = CMND_BTL_GET_RAND(0, JUDGE_CMND_SUCCESS_RAND);

	if (_rate + randVal > _skillDif)
	{
		ret = true;
	}
	else
	{
		ret = false;
	}

	DEBUG_PRINT_CALC("\x0081\x009a JUDGE CMND SUCCESS : [RATE][" + _rate + "] [SKILLDIF][" + _skillDif + "][RAND][" + randVal + "] [JUDGE][" + ret + "]\n");
	return ret;
};
JudgeRate_PowerValue <- function ( _rate, _skillDif )
{
	local powerValue = 1.0;
	local randVal = CMND_BTL_GET_RAND(0, JUDGE_CMND_SUCCESS_RAND);
	local sum = randVal + _rate;

	if (sum > _skillDif * 1.5)
	{
		powerValue = 1.2;
	}


	if (sum < _skillDif * 0.5)
	{
		powerValue = 0.80000001;
	}

	DEBUG_PRINT_CALC("\x0081\x009a POWER VALUE[" + powerValue + "] RandVal[" + randVal + "] SUM[" + sum + "] SKILL_UP[" + _skillDif * 1.5 + "] SKILL_DOWN[" + _skillDif * 0.5 + "]\n");
	return powerValue;
};
GetCmndPriority <- function ( _bAtk, _bSkill, _cmnd )
{
	local ret = 0;
	local ksnAtk = 0;

	if (_bAtk == true)
	{
		ksnAtk = 1;
	}


	if (_bSkill)
	{
		ret = 0;
	}
	else
	{

		if (ksnAtk == _cmnd)
		{
			ret = 2;
		}
		else
		{
			ret = 1;
		}
	}

	return ret;
};
GetCmndDmgPower <- function ( _prio )
{
	local ret = 1.0;

	if (_prio == 0)
	{
		ret = DmgPower[0];
	}
	else
	{

		if (_prio == 1)
		{
			ret = DmgPower[1];
		}
		else
		{
			ret = DmgPower[2];
		}
	}

	return ret;
};
GetCmndAtkPower <- function ( _prio )
{
	local ret = 1.0;

	if (_prio == 0)
	{
		ret = AtkPower[0];
	}
	else
	{

		if (_prio == 1)
		{
			ret = AtkPower[1];
		}
		else
		{
			ret = AtkPower[2];
		}
	}

	return ret;
};
CalFinalRevision <- function ( teamId, AtkParamId = 0, DefParamId = 0 )
{
	local subTeamLv = [
		0
	];
	CMND_BTL_GET_CALC_PARAM(10, teamId, true, AtkParamId, DefParamId, subTeamLv);
	DEBUG_PRINT_CALC("\x0081\x009a teamId = [" + teamId + "], subTeamLv = [" + subTeamLv[0] + "]\n");

	if (subTeamLv[0] >= 0)
	{
		return 1.0;
	}

	local sub = -subTeamLv[0];

	if (sub > 30)
	{
		return 0.2;
	}

	local final = 0.00079999998 * sub * sub - 0.0517 * sub + 1.0;
	return final;
};
CalcSuccessRateExp <- function ( _tec )
{
	local all = -0.00050000002 * (_tec * _tec) + 0.1122 * _tec + 0.88779998;
	DEBUG_PRINT_CALC("\x0081\x009a SucRateExp : -0.0005 * (" + _tec + " * " + _tec + ")) + (0.1122 * " + _tec + ") + 0.8878 = " + all + ";\n");
	return -0.00050000002 * (_tec * _tec) + 0.1122 * _tec + 0.88779998;
};
CalcAtkParamBase <- function ( _prm0, _prm1 )
{
	DEBUG_PRINT_CALC("\x0081\x009a Calc Offence Param\n");
	return _prm0 + _prm1;
};
CalcDefParamBase <- function ( _prm0, _prm1 )
{
	DEBUG_PRINT_CALC("\x0081\x009a Calc Defence Param\n");
	return _prm0 + _prm1;
};
CalcKepParamBase <- function ( _prm0, _prm1 )
{
	DEBUG_PRINT_CALC("\x0081\x009a Calc Keeper Param\n");
	return _prm0 + _prm1;
};
CalcChnParamBase <- function ( _prm0, _prm1, _num )
{
	local power = 0;

	if (_num == 0)
	{
		power = _prm0 + _prm1;
	}
	else
	{

		if (_num == 1)
		{
			power = _prm0 + _prm1;
		}
		else
		{

			if (_num == 2)
			{
				power = _prm0 + _prm1;
			}
		}
	}

	return power;
};
CalcCmndPowerExp <- function ( _prmBase, _cmnd_pow )
{
	local all = -0.00030000001 * (_prmBase * _prmBase) + 0.53100002 * _prmBase + 0.4693 + _cmnd_pow;
	DEBUG_PRINT_CALC("\x0081\x009a POWER BASE : ((-0.0003 * (" + _prmBase + " * " + _prmBase + ")) + (0.531 * " + _prmBase + ") + 0.4693) * " + _cmnd_pow + " = " + all + ";\n");
	return -0.00030000001 * (_prmBase * _prmBase) + 0.53100002 * _prmBase + 0.4693 + _cmnd_pow;
};
CalcFaulCoeffExp <- function ( _cmn_prm )
{
	return 9.9999997e-005 * _cmn_prm * _cmn_prm + 0.075599998 * _cmn_prm - 0.0757;
};
CalcSkillFaulExp <- function ( _skill_faul, _drv_faul, _tec_faul )
{
	return _skill_faul - (_drv_faul + _tec_faul) * 0.5;
};
GetElementRevision <- function ( _player, _skill )
{
	local ElementRev = [
		5,
		-5,
		0
	];
	local elementIdx = 0;
	DEBUG_PRINT_CALC("\x0081\x009a ELEMENT PLAYER[" + _player + "] SKILL[" + _skill + "] ");

	if (_player == _skill)
	{
		elementIdx = 0;
		DEBUG_PRINT_CALC(" GOOD!!!\n");
	}
	else
	{

		if (_player == 4 && _skill == 1 || _player == 1 && _skill == 2 || _player == 2 && _skill == 3 || _player == 3 && _skill == 4)
		{
			elementIdx = 1;
			DEBUG_PRINT_CALC(" BAD!!!\n");
		}
		else
		{
			elementIdx = 2;
			DEBUG_PRINT_CALC(" ...\n");
		}
	}

	return ElementRev[elementIdx];
};
GetDmgPowerForElement <- function ( _atk_elem, _def_elem )
{
	local power = 1.0;

	if (_atk_elem == 4 && _def_elem == 1 || _atk_elem == 1 && _def_elem == 2 || _atk_elem == 2 && _def_elem == 3 || _atk_elem == 3 && _def_elem == 4)
	{
		power = DmgPowerElement;
	}

	return power;
};
GetElementMerit <- function ( _playerElem, _enemyElem )
{

	if (_playerElem == 4 && _enemyElem == 1 || _playerElem == 1 && _enemyElem == 2 || _playerElem == 2 && _enemyElem == 3 || _playerElem == 3 && _enemyElem == 4)
	{
		return -1;
	}
	else
	{

		if (_playerElem == 1 && _enemyElem == 4 || _playerElem == 2 && _enemyElem == 1 || _playerElem == 3 && _enemyElem == 2 || _playerElem == 4 && _enemyElem == 3)
		{
			return 1;
		}
	}

	return 0;
};
GetGpDemerit <- function ( _id, _val )
{

	if (_val == 0)
	{
		return 0.5;
	}

	return 1.0;
};
GetShootLv_RevisionParam <- function ( _id, _lv, _arg, _bAvt, _kind )
{

	if (_bAvt)
	{

		if (_id == 5 || _id == 10)
		{
			local kick = _arg[0] * ShootPowParam[_lv][0];
			local tech = _arg[2] * ShootPowParam[_lv][1];
			DEBUG_PRINT_CALC("\x0081\x009a \x0083V\x0083\x0085\x0081[\x0083g\x0081@\x0083\x008b\x0081[\x0083v\x0083V\x0083\x0085\x0081[\x0083g\n");
			DEBUG_PRINT_CALC("\x0081\x009a KICK [" + kick + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (kick + tech) + "]\n");
			return kick + tech;
		}
		else
		{

			if (_id == 6 || _id == 9)
			{
				local kick = _arg[0] * 0.80000001;
				local tech = _arg[2] * 0.2;
				DEBUG_PRINT_CALC("\x0081\x009a \x0083w\x0083f\x0083B\x0083\x0093\x0083O\x0081@\x0083{\x0083\x008c\x0081[\x0083V\x0083\x0085\x0081[\x0083g\n");
				DEBUG_PRINT_CALC("\x0081\x009a KICK [" + kick + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (kick + tech) + "]\n");
				return kick + tech;
			}
			else
			{

				if (_id == 2 || _id == 13)
				{
					local drbl = _arg[1] * 0.80000001;
					local tech = _arg[2] * 0.2;
					DEBUG_PRINT_CALC("\x0081\x009a \x0082\x00a9\x0082\x00ed\x0082\x00b7\x0081@\x0082\x00c6\x0082\x00c1\x0082\x00cf\n");
					DEBUG_PRINT_CALC("\x0081\x009a DRBL [" + drbl + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (drbl + tech) + "]\n");
					return drbl + tech;
				}
				else
				{

					if (_id == 3 || _id == 12)
					{
						local blc = _arg[3] * 0.80000001;
						local tech = _arg[2] * 0.2;
						DEBUG_PRINT_CALC("\x0081\x009a \x0083u\x0083\x008d\x0083b\x0083N\x0081@\x0083X\x0083\x0089\x0083C\x0083f\x0083B\x0083\x0093\x0083O\n");
						DEBUG_PRINT_CALC("\x0081\x009a BLK [" + blc + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (blc + tech) + "]\n");
						return blc + tech;
					}
					else
					{

						if (_id == 4 || _id == 11)
						{
							local cat = _arg[6] * 0.80000001;
							local tech = _arg[2] * 0.2;
							DEBUG_PRINT_CALC("\x0081\x009a \x0083L\x0083\x0083\x0083b\x0083`\x0081@\x0083p\x0083\x0093\x0083`\x0083\x0093\x0083O\n");
							DEBUG_PRINT_CALC("\x0081\x009a CAT [" + cat + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (cat + tech) + "]\n");
							return cat + tech;
						}
					}
				}
			}
		}
	}
	else
	{

		if (_id == 5 || _id == 7)
		{
			local kick = _arg[0] * ShootPowParam[_lv][0];
			local tech = _arg[2] * ShootPowParam[_lv][1];
			DEBUG_PRINT_CALC("\x0081\x009a \x0083V\x0083\x0085\x0081[\x0083g\x0081@\x0083\x008b\x0081[\x0083v\x0083V\x0083\x0085\x0081[\x0083g\n");
			DEBUG_PRINT_CALC("\x0081\x009a KICK [" + kick + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (kick + tech) + "]\n");
			return kick + tech;
		}
		else
		{

			if (_id == 4 || _id == 11)
			{
				local kick = _arg[0] * 0.80000001;
				local tech = _arg[2] * 0.2;
				DEBUG_PRINT_CALC("\x0081\x009a \x0083w\x0083f\x0083B\x0083\x0093\x0083O\x0081@\x0083{\x0083\x008c\x0081[\x0083V\x0083\x0085\x0081[\x0083g\n");
				DEBUG_PRINT_CALC("\x0081\x009a KICK [" + kick + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (kick + tech) + "]\n");
				return kick + tech;
			}
			else
			{

				if (_id == 0 || _id == 10)
				{
					local drbl = _arg[1] * 0.80000001;
					local tech = _arg[2] * 0.2;
					DEBUG_PRINT_CALC("\x0081\x009a \x0082\x00a9\x0082\x00ed\x0082\x00b7\x0081@\x0082\x00c6\x0082\x00c1\x0082\x00cf\n");
					DEBUG_PRINT_CALC("\x0081\x009a DRBL [" + drbl + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (drbl + tech) + "]\n");
					return drbl + tech;
				}
				else
				{

					if (_id == 1 || _id == 8)
					{
						local blc = _arg[3] * 0.80000001;
						local tech = _arg[2] * 0.2;
						DEBUG_PRINT_CALC("\x0081\x009a \x0083u\x0083\x008d\x0083b\x0083N\x0081@\x0083X\x0083\x0089\x0083C\x0083f\x0083B\x0083\x0093\x0083O\n");
						DEBUG_PRINT_CALC("\x0081\x009a BLK [" + blc + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (blc + tech) + "]\n");
						return blc + tech;
					}
					else
					{

						if (_id == 2 || _id == 6)
						{
							local cat = _arg[6] * 0.80000001;
							local tech = _arg[2] * 0.2;
							DEBUG_PRINT_CALC("\x0081\x009a \x0083L\x0083\x0083\x0083b\x0083`\x0081@\x0083p\x0083\x0093\x0083`\x0083\x0093\x0083O\n");
							DEBUG_PRINT_CALC("\x0081\x009a CAT [" + cat + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (cat + tech) + "]\n");
							return cat + tech;
						}
					}
				}
			}
		}
	}


	if (_kind == 0)
	{
		local drbl = _arg[1] * 0.80000001;
		local tech = _arg[2] * 0.2;
		DEBUG_PRINT_CALC("\x0081\x009a DRBL [" + drbl + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (drbl + tech) + "]\n");
		return drbl + tech;
	}
	else
	{

		if (_kind == 1)
		{
			local blc = _arg[3] * 0.80000001;
			local tech = _arg[2] * 0.2;
			DEBUG_PRINT_CALC("\x0081\x009a BLK [" + blc + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (blc + tech) + "]\n");
			return blc + tech;
		}
		else
		{

			if (_kind == 2)
			{
				local cat = _arg[6] * 0.80000001;
				local tech = _arg[2] * 0.2;
				DEBUG_PRINT_CALC("\x0081\x009a CAT [" + cat + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (cat + tech) + "]\n");
				return cat + tech;
			}
			else
			{

				if (_kind == 3)
				{
					local kick = _arg[0] * 0.80000001;
					local tech = _arg[2] * 0.2;
					DEBUG_PRINT_CALC("\x0081\x009a KICK [" + kick + "] TECH[" + tech + "] LV[" + _lv + "] SUM[" + (kick + tech) + "]\n");
					return kick + tech;
				}
			}
		}
	}

	return 0;
};
SKILL_EFF_PLUS_CRITICAL <- 14;
SKILL_EFF_SCC_DOWN <- 15;
GetCritialPer <- function ( _id, _luck, _playerID )
{
	local value = _luck * 0.029999999;
	local num = [
		0
	];
	CMND_BTL_GET_PLY_SKILL_EFFECTIVE(0, _playerID, SKILL_EFF_PLUS_CRITICAL, 0, num);

	if (num[0] > 0)
	{
		DEBUG_PRINT_CALC("\x0081\x009a GetCritialPer[\x0083N\x0083\x008a\x0083e\x0083B\x0083J\x0083\x008b\x0081I] : " + num[0] + "\n");
		value = value * 1.5;
	}

	local num2 = [
		0
	];
	CMND_BTL_GET_PLY_SKILL_EFFECTIVE(0, _playerID, SKILL_EFF_SCC_DOWN, 0, num2);

	if (num2[0] > 0)
	{
		DEBUG_PRINT_CALC("\x0081\x009a GetCritialPer[\x0089u\x0095a\x0090_\x0081I] : " + num2[0] + "\n");
		value = value * 0.30000001;
	}

	DEBUG_PRINT_CALC("\x0081\x009a CRITICAL_RATE[ " + value + " ]\n");
	local rand = CMND_BTL_GET_RAND(0, 10001) * 0.0099999998;

	if (value > rand)
	{
		DEBUG_PRINT_CALC("\x0081\x009a \x0083N\x0083\x008a\x0083e\x0083B\x0083J\x0083\x008b\x0094\x00ad\x0090\x00b6\x0081I\x0081I\n");

		if (num2[0] > 0)
		{
			return 4.0;
		}

		return 2.0;
	}

	return 1.0;
};
IsMiss_HeadVolley <- function ( _id, _avt )
{

	if (_avt)
	{

		if (_id == 6 || _id == 9)
		{
			local rand = CMND_BTL_GET_RAND(0, 99);

			if (rand < 6)
			{
				return true;
			}
		}
	}
	else
	{

		if (_id == 4 || _id == 11)
		{
			local rand = CMND_BTL_GET_RAND(0, 99);

			if (rand < 2)
			{
				return true;
			}
		}
	}

	return false;
};
SetSklBtlTelop <- function ( name, vP, vSz, fSc = 1.0, fAl = 1.0 )
{
	local vPos = [
		0,
		0,
		0
	];
	vPos[0] = vP[0] - vSz[0] / 2;
	vPos[1] = vP[1] - vSz[1] / 2;
	CMND_2DO_POS_SET_TELOP(name, vPos[0], vPos[1]);
	CMND_2DO_SCL_SET_TELOP(name, fSc, fSc);
	CMND_2DO_CLR_ALP_SET_TELOP(name, fAl);
};
ViewSklBtlTelop <- function ( hT, vP, vSz, fSc = 1.0, fAl = 1.0 )
{
	local vPos = [
		0,
		0,
		0
	];
	vPos[0] = vP[0] - vSz[0] / 2;
	vPos[1] = vP[1] - vSz[1] / 2;
	CMND_SET_POSRY(hT, vPos);
	CMND_SET_SCALE(hT, fSc);
	CMND_SET_ALPHA(hT, fAl);
};
ScViewSklBtl <- function ( skl_0, skl_1, win )
{
	local hTelop_0;
	local hTelop_1;
	local hBGEff;
	local vTelopSize_0 = [
		0,
		0
	];
	local vTelopSize_1 = [
		0,
		0
	];
	local vTelopPos_0 = [
		0,
		0
	];
	local vTelopPos_1 = [
		0,
		0
	];
	local nAnmCnt = 0;
	local lang = CMND_GET_LANGUAGE_CODE();
	StartBrightFade(SCREEN_A, -1.0, 20.0);

	if (IsTacName(skl_0))
	{
		skl_0 = MakeTacFileName(skl_0);
	}


	if (IsTacName(skl_1))
	{
		skl_1 = MakeTacFileName(skl_1);
	}

	CMND_2DO_CREATE_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", 1, 12, 0, skl_0, vTelopSize_0, 6);
	CMND_2DO_CREATE_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", 1, 12, 0, skl_1, vTelopSize_1, 6);
	hBGEff = CMND_CREATE_CHARA(7, "\x008bZ\x008bZ\x0094w\x008ci", "data/effect/ega0019.xc", "Effect", 1);
	local sndHdl = 0;

	if (win == skl_0)
	{
		sndHdl = CMND_SND_OPEN_EVENT("str_104");
	}
	else
	{
		sndHdl = CMND_SND_OPEN_EVENT("str_105");
	}

	WaitLoading(hBGEff);

	while (CMND_SND_IS_LOADING(sndHdl))
	{
		suspend();
	}

	CMND_SET_ENABLE(hBGEff, true);
	CMND_SET_MOTION(hBGEff, "01", 0, 0);
	CMND_2DO_STATE_DRAW_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", true);
	CMND_2DO_CLR_ALP_SET_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", 0.0);
	CMND_2DO_STATE_DRAW_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", true);
	CMND_2DO_CLR_ALP_SET_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", 0.0);
	CMND_SND_PLAY(sndHdl);
	suspend();
	local assPos_0 = vTelopSize_0[0] / 2;
	local assPos_1 = vTelopSize_1[0] / 2;
	vTelopPos_0[0] = 320.0 + vTelopSize_0[0] / 2.0;
	vTelopPos_0[1] = 80;
	vTelopPos_1[0] = -vTelopSize_1[0] / 2.0;
	vTelopPos_1[1] = 160;
	CMND_2DO_CLR_ALP_SET_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", 1.0);
	CMND_2DO_CLR_ALP_SET_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", 1.0);

	for( local i = 1; i <= 2; i++ )
	{
		local t = 1.0 / 2.0 * i;
		vTelopPos_0[0] = (1.0 - t) * 320.0 + t * (160.0 + 40.0);
		vTelopPos_1[0] = (1.0 - t) * -vTelopSize_1[0] + t * (160.0 - 40.0);
		SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", vTelopPos_0, vTelopSize_0);
		SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", vTelopPos_1, vTelopSize_1);
		suspend();
	}

	local sttPos_0 = vTelopPos_0[0];
	local sttPos_1 = vTelopPos_1[0];

	for( local i = 1; i <= 24; i++ )
	{
		local t = 1.0 / 24.0 * i;
		vTelopPos_0[0] = (1.0 - t) * sttPos_0 + t * 160.0 + assPos_0;
		vTelopPos_1[0] = (1.0 - t) * sttPos_1 + t * 160.0 + assPos_1;
		SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", vTelopPos_0, vTelopSize_0);
		SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", vTelopPos_1, vTelopSize_1);
		suspend();
	}

	local up_move = [
		-10.0,
		20.0,
		-20.0
	];
	local down_move = [
		10.0,
		-20.0,
		20.0
	];
	local sttPos_0 = vTelopPos_0[1];
	local sttPos_1 = vTelopPos_1[1];

	for( local i = 1; i <= 5; i++ )
	{

		if (i >= 0 && i <= 2)
		{
			local t = 1.0 / 2.0 * i;

			if (win == 0)
			{
				vTelopPos_0[1] = (1.0 - t) * 80.0 + t * 120.0;
			}
			else
			{
				vTelopPos_1[1] = (1.0 - t) * 160.0 + t * 120.0;
			}
		}


		if (i >= 2)
		{
			local t = 1.0 / 4.0 * (i - 2);

			if (win == 0)
			{
				vTelopPos_1[1] = (1.0 - t) * sttPos_1 + t * 320.0;
			}
			else
			{
				vTelopPos_0[1] = (1.0 - t) * sttPos_0 + t * -90.0;
			}
		}


		if (i >= 3)
		{
			local t = 1.0 / 3.0 * (i - 3);

			if (win == 0)
			{
				vTelopPos_0[1] += down_move[i - 3];
			}
			else
			{
				vTelopPos_1[1] += up_move[i - 3];
			}
		}

		SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", vTelopPos_0, vTelopSize_0);
		SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", vTelopPos_1, vTelopSize_1);
		suspend();
	}


	if (win == 0)
	{
		vTelopPos_0[0] = 160 + assPos_0;
		vTelopPos_0[1] = 120;
	}
	else
	{
		vTelopPos_1[0] = 160 + assPos_1;
		vTelopPos_1[1] = 120;
	}

	SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0", vTelopPos_0, vTelopSize_0);
	SetSklBtlTelop("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1", vTelopPos_1, vTelopSize_1);
	CMND_SET_ENABLE(hBGEff, false);
	WaitFrame(30);
	StartBrightFade(SCREEN_B, -1.0, 20.0);
	CMND_2DO_DELETE_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_0");
	CMND_2DO_DELETE_TELOP("\x008bZ\x0083e\x0083\x008d\x0083b\x0083v_1");
	CMND_DELETE_CHARA(hBGEff);
	CMND_SND_CLOSE(sndHdl);
};
Debug_CmndParamPrint <- function ( _prm, _side )
{
	DEBUG_PRINT_CALC("SELECT_CMND [" + _side + "] [POW : " + _prm[0] + " ] [DIFF : " + _prm[1] + " ] [FAUL : " + _prm[2] + " ] [ATTR : " + _prm[3] + " ] [NUM : " + _prm[4] + "]\n");
};
Debug_CharaParamPrint <- function ( _prm, _side )
{
	DEBUG_PRINT_CALC(_side + " PARAM [KICK : " + _prm[0] + " ] [DRV : " + _prm[1] + " ] [TEC : " + _prm[2] + " ] [BLC : " + _prm[3] + " ] [SPD : " + _prm[4] + " ] [STM : " + _prm[5] + " ] [CTH : " + _prm[6] + " ] [LCK : " + _prm[7] + " ]\n");
};

