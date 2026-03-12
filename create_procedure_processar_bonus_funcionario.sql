CREATE OR REPLACE PROCEDURE SYSTEM.processar_bonus_funcionario (p_id_funcionario IN NUMBER)
IS
	v_nome		varchar2(100);
	v_salario	NUMBER;
	v_bonus		NUMBER;
BEGIN
	SELECT 	nome,	salario INTO
			v_nome,	v_salario
			FROM funcionario
			WHERE id_funcionario = p_id_funcionario;

	IF v_salario < 4000 THEN
		v_bonus := v_salario * 0.10;
	ELSE
		v_bonus := v_salario * 0.05;
	END IF;
	
	INSERT INTO historico_bonus 
		(id_funcionario,	valor_bonus) VALUES
		(p_id_funcionario,	v_bonus);
	COMMIT;
	DBMS_OUTPUT.PUT_LINE('Bônus de ' || v_nome || ' processado!');
END;