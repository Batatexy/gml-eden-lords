// Recuperação de STAMINA
function StaminaRecovery()  {
	
	// Se STAMINA igual ou abaixo de 0, entra no modo de CANSADO
	if (stamina <= 0 and !isTired) {
		isTired = true; SaveReal("isTired", isTired);
		stamina = 0; SaveReal("stamina", stamina);
		staminaPauseTimer = -20; SaveReal("staminaPauseTimer", staminaPauseTimer); // Deixa o TIMER abaixo de 0 para levar mais tempo para recuperar
	}
	
	// Diferentes velocidades de recuperação de STAMINA em cada ESTADO
	switch (state) {
		case (statesHumanEnum.GOD):
		{
			stamina = staminaValue; life = lifeValue;
			SaveReal("life", life); SaveReal("stamina", stamina);
			break
		}
		case (statesHumanEnum.FREE):
		case (statesHumanEnum.PRESIT):
		case (statesHumanEnum.SIT):
		case (statesHumanEnum.POSTSIT):
		case (statesHumanEnum.PRECHANGEWEAPON):
		case (statesHumanEnum.POSTCHANGEWEAPON):
		case (statesHumanEnum.PREUSEGLASSES):
		case (statesHumanEnum.USEGLASSES):
		case (statesHumanEnum.PREOPENCHEST):
		case (statesHumanEnum.OPENCHEST):
		case (statesHumanEnum.GRABITEM):
		{
			if ((!isJump and !isDoubleJump and !isWallJump) or (jumpTimer > jumpTimerValue) or (isTired)) {
				IncreaseStaminaPauseTimer()
			} break
		}
		case (statesHumanEnum.PREUSEITEM):
		case (statesHumanEnum.USEITEM):
		case (statesHumanEnum.POSTUSEITEM):
		case (statesHumanEnum.POSTATTACK):
		case (statesHumanEnum.LAND):
		{
			IncreaseStaminaPauseTimer(0.25)
			break
		}
		case (statesHumanEnum.PRESWING):
		case (statesHumanEnum.SWING):
		case (statesHumanEnum.LEDGE):
		{
			IncreaseStaminaPauseTimer(0.125)
			break
		}
		case (statesHumanEnum.PREBLOCK):
		case (statesHumanEnum.POSTBLOCK):
		case (statesHumanEnum.BLOCK):
		{
			IncreaseStaminaPauseTimer(0.0625)
			break
		}
	}
	
	// Se o valor de STAMINA mudar, resetar o TIMER
	if (stamina < lastStaminaValue and !isTired) {
		staminaPauseTimer = 0; SaveReal("staminaPauseTimer", staminaPauseTimer);
	}
	
	// Sair de CANSADO após uma quantia de STAMINA ser recuperada
	if (stamina > staminaValue / 5) {
		isTired = false; SaveReal("isTired", isTired);
	}
	
	// Ao pular, a STAMINA só volta a recarregar após um tempo
	if ((isJump or isDoubleJump or isWallJump)) {
		if (jumpTimer < jumpTimerValue) {
			jumpTimer++
		}
	} else {
		jumpTimer = 0	
	}
	
	// Salvar o valor de STAMINA para caso ela mude no próximo FRAME
	lastStaminaValue = stamina
	
}

// Recarregar STAMINA
function IncreaseStaminaPauseTimer(m = 1) {
	// Antes de recarregar a STAMINA, passar por um TIMER
	if (staminaPauseTimer > staminaPauseTimerValue) {
		// Somar STAMINA com um multiplicador opcional, caso queira  tornar mais rápida ou mais lenta
		if ((stamina + staminaGain) < staminaValue) {
			stamina += staminaGain * m
		} else {
			stamina = staminaValue
		} SaveReal("stamina", stamina)
	// Somar TIMER
	} else {
		staminaPauseTimer++; SaveReal("staminaPauseTimer", staminaPauseTimer);
	}	
}