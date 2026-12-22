Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974659;
	b=gEz57YEPuRctCGVAK+un6DUsx+kZWtIpSg5T694/j04mxk0bt3orRMEGJESHqfaeivBt
	 Bs6dAu8zmmmLRBqCP+XAPCxPN+H1U/MSYxHbWcbG8jx4BFWBjrVR+MzTLvw0RTFp4qC/b
	 fxmm707pro9V09gNXCMAc+WPZL1sL0mVTQQ5O+6/JLAxFie+YeL6/xdsynbAZky5JXTWI
	 qcugA5ChoaHFeRc7wPUEPxWfGBZrriFSfkpztWoO9mTnVo1wpejJhkQ9Z1oj28yhnqjet
	 FbO0v7YzLTRl2HtgQCrirDWY1TtmjqP4NDI1NByZYnkOtluFT7Wm6ug7IWliRgm2DiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974659;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=25rLP2JJqZN92yjVV57aTq6OsBFtfg0d31wPZ7QPAz0=;
	b=J/bYSKOOgSgODJ42hf309mF7EtsGRoVr/3vdJtJFTWaJK3Sy4fOQqUxNUVpKDSGm5lbN
	 RcS6jwigXXncDwjekxOFFMLmCTAV6PqgrFLA9abYVlHsxzM9ULcdb3sdrtoP2MhC3u3pI
	 Am6DbBb1TkY9mjVzPUPBrwbaiUuOCIHvVrqyxWq5DN4FOL2xz15oTEwZqAcU7WQwqiNW8
	 4Kn7ck3CcXG+JvJGuL1fndVqA6UwLS8HQlCDV7W9yUPMfOFA9gB+fU6lhbzUL1v9mKNPA
	 4AtICIp6ip1gkbbVJ2XEZxgxDVarLGNJF5vdicGsfMWU3z8hx0CKrQozkeuv0CHF0+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ma3Nnvxz;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=h3iwvlxe;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B13606A31A;
	Tue, 22 Dec 2026 21:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ma3Nnvxz;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=h3iwvlxe
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797974617; bh=25rLP2JJqZN92yjVV57aTq6
	OsBFtfg0d31wPZ7QPAz0=; b=ma3NnvxzJlyoY5kCQh2UUcgAyz3HUkQgvlBVrm20wZ32bHrTIN
	3MKFj44+csI50mLpVa36ZX1X36Q+o/TrBlBA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=From:To:Subject:Date:Message-ID; t=1797974617; bh=25rLP2JJqZN92yjVV57aTq6
	OsBFtfg0d31wPZ7QPAz0=; b=h3iwvlxec4uzuCmuOWKQMr2FrBVWhPNOgtVa5KrR9UfyK60doi
	cdSxKsq0KJXpnCm7jh4lpyCj1soRhRnDx8PCX8LKZD/VEePeEJTf8A13XogmYoq6U5Ym6Ai6nez
	tV7N8p8SDJTYG8ktUGQPyyZO9lrBXxPaTqKkEp1N86bXUH2imXUVnBpt6gyqupGL8PGn/tyJ0P+
	xY4MVa1cMguXuZpiJaeBlWD45uf3q6UKfKFM6DUZ4ey3r9kEMkOhqbtYdfSBUCF0RvZvi8tzVi8
	C0+wChEFe959+APJ73ryXVbI2FIpL9pYvgO4b2/sGRsezCKUjIjRsu87IumNznJd3SA==;
Message-Instance: m=1; h=sha256:heJvDTstF8WVPgaZMNUfopEerzPqVgbSFGz8jx6b
	dXE=:uTRDHHlKWGJVQrEq2bK7sblBbByJvnVFvH8hzvb3lZ4=;
DKIM2-Signature: i=1; m=1; t=1797974617; d=mainlining.org; mf=PG11emFmZmVy
	a2FkaXJAbWFpbmxpbmluZy5vcmc+; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVyc3Nv
	bkBrZXJuZWwub3JnPg==,PGFuZGkuc2h5dGlAa2VybmVsLm9yZz4=,PGJvZEBrZXJuZWwub3Jn
	Pg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGtyemtAa2VybmVsLm9yZz4=,PG1jaGVoYWJAa2VybmVsLm9yZz4=,
	PHJmb3NzQGtlcm5lbC5vcmc+,PHJvYmhAa2VybmVsLm9yZz4=,PGJyeWFuLm9kb25vZ2h1ZUBs
	aW5hcm8ub3JnPg==,PHZsYWRpbWlyLnphcG9sc2tpeUBsaW5hcm8ub3JnPg==,PGxvaWMucG91
	bGFpbkBvc3MucXVhbGNvbW0uY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,
	PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWkyY0B2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LW1lZGlhQHZnZXIu
	a2VybmVsLm9yZz4=,PHBob25lLWRldmVsQHZnZXIua2VybmVsLm9yZz4=; s=
	v2-ed25519-20261206:ed25519-sha256:9wccuBZLjhUj+nQzGNQ0tAEYjDIDmGTIPEMP3oLS
	/U4rJf8f43X1JoO/9HXfu8kyPxZzvvjaty3sYNhUXYQiAA==|v2-mldsa44-20261206:
	mldsa44:QnZKnnj/GENjjHr5IefSg8yMy7Or+Np1+kqCiZbhyBS4I8/fjBQYSs2D/IJn20+8
	wsUHAbQIt5WX2CgQmOYS8DGWF54KuNGnEBLYigQJ2PdCCCMDbRh22WX1218nMJtknKcKFzW5
	juRFueSvAhBDCwILi6SiZLz4TGds8N715kXpZ0X82JYNtocwIfecOLsDSBWGdZ+DP6Ocxuzm
	w+8wAcz9TCejfMma9wDDXGw3dBa5Ku8HIVhtVgtkiMWBO4QJrzdHcywfGmx9Wf5TSICpbZy0
	swyop3qDenMx7g6o5Mr9SovNYsbS5dfHTzi8624JjOA1Dyi2oXwDPG6Z3iROWojpi3cz5ZMW
	3Sc73mUylhYwSBhrkAky8B36+ZNMKx7I01c/IJMB9OX06CTdbOSTTL67g0RKb5gUmNj7uhgx
	XOd4oPrUTqopqYqRHo8sP/s+QIaMT9QL+b9x1EzHvQ5TA55Y2MOxHXykBMSj1hfgnO2CUn/I
	yK5OGPFr99UBPtfnev7Woe5639qbtZhnsSBBsPVyE5IFIpMRkHXolXq3IFQ0obdgBIvUMuZC
	1/88QLBsMJA1ry+n5lDjYV7erE+45pvAf1e5Hoq1HY/6+LfVqdwR3+SQ/vbdYeycnI9PBIRe
	fdHxb8DQM+LB4qaqqLdxYJU48xoM+v8P4MpH7uD2NHtrSJRrcHtlLEiPzoMnmQOh06uvXCsf
	IHg7oz6kjHlIPCLr0+2dsQG6Mx/3KeoAD8GGIn8iYnvxnlh81UPH8vrykLpmRMn6OD5jrP+o
	tteoEuEciyjdbNRbEk6yJOunUrlZolZgNIziGwFsbAOni2tMDWKpXQ93C6ONswmhEJSuKhoK
	Fv5DHEtqat6eI4zjx71n/L7689/Qa18slaLn9VnK9yOd/QqTQgyGUsRgLKPHu/PPcoIAs8ER
	KcKN4v3Bq8GVHerb6shfGJvTPacd02YM8k0AnDiACMKLRChlJW4Qopi0rBW9/L8FWKN3RExD
	nbppuEdN7QwN4PJOfSBOSZI8Hy4z9fAJemisaTCdlQxx0AHQ6JwmSw1u2ux1/aJk5hGXJWCU
	P6miTdtcozgArlg8FQbqA+YWaSAuph3jSdqmjC3uT11YLGQ4xwG6Jy2FoBRRtRUMJQN2Z+iL
	hacdu1bA6WQ4H0mdtrlYB9YAbslTskva9A0zb5qD2cb7TyqHL5Bi0pqwK9UjSjz74Qnc3ty4
	sZCvQpHPsF9L0ZFP0MRfK3BKHYypMeY+rhUMbIEW7Q/cpo0bJKS5v6mcTknUzTtcNlr1z63a
	uB76bB5UqD36Yjm1UmIuwE7SP9SBCqXWCyql/PkypkjrXc/Ya8jMCbF3KHuyti4MTPXrPprD
	2oILbbG8JTEX9S4awY5yddebNDGsujFyrk6QLuHZscjpS6lkZr0ny09+MaJRF1oOEXumNAOx
	F5U3nyS6L5DCjUWkGf8RnRq8xtdq76ePQtJAwxyLowEroyXF7/gbG3F82EfgsSLLLSbEQe8t
	/w/RTqW1HGFxy9xKtGLMQOFNSUphMCECz0NttLUryUL6cZxQY1jvlsCpV1kxM7uJfpATcRc7
	BJ305f7HtYKS58qSdmP5cr8VhZqpcG+r0e5Mwhiaj8/Qhji/58CF+d/y9iqh9CxvLwpLtgP1
	79eK9Us52S4CdPEaSkFyw6r3kZL1UHBzz8YTNelxs346lHlwAP0NNszdNKD1+cmy5fDdhy8q
	0QldiMobYqUwCWoMn8AePWVw+foD6D4ojWbfQ+mxzqL/2OxA8T9VITdNbDYOqmIf4gYqDRDy
	m9+3cS4UssIMu5i/Lrm63i5IeX2KOJauhByPkR2hqfpcamBr6vmxCncKzfCH1CAmG1qUu9i1
	GnXvi2ksMvdvzT98lokPxiNt9+GEmzckV/obQ8+w6PSUStHZAut4o9equKwxAPpFgtKo3m3z
	TPsuW5g208qn13dEkusTCsLZ514VIX4se6se9+sNJu06jzxa9PkYbObMYl/DmrSuIJAPHXWz
	dRtxamQNWrXudxE/4iSQMe3QwknsimQPfohpZ6rJ3sWglOQJBIkCzjm43/RnQJ336wai2mPh
	ytlKw3UWPBjxk/5vZKmLrgrUb5p3Bv3wLOjoRXgGSGVAvf2OeOTWghjg0hGpSq9jfQfYqaAz
	luCXEHlQ6dbLdNCQXvqqYxvDiVsHXrf6a1W/YSYa5wFnRt+EeC4nNqUoQGoJTMfHKL91LqWb
	Vw+hne2vikIH4CPp8XT+Qma7e/NsVC17aGa7Pb3JN4r0ao0dl9JBhBe1rPk/KcypPvlzqWDs
	3K1T83+bahTAEfxyzhcFbWB7Hy632rNR8SrLgBGZe6MOzRPF7NXzLvluqvx3d2Md5+My1yNG
	uJyPEncImygrEluR/jYvsurir/2fKAMKilQgc/pQpiNz4jyWSLhLfXZaLViKb5w/NfLaj9N8
	9cHI6NuNuAT5mRiKExMwXmyIWJ3qFgwnOr+MybrXUwiiSyOp3lAkX/8qW96u/F6FoFq1jQ/B
	n2wkTurKLeRHOrXfnWTuroMbgM8BXE8sU0crja9WC7AB5pjFyCUauP0hqU62RBZ4IgeJWXZA
	Xc0XbCrII3PfV58V7RK8XVPqH70xqLPOFfLvrhV+l13W+mO4I2QDNheL/UYbQoznQAMHvrDi
	zf83rJWFcI1TU+oGv+WF+jwsB7FgWOka6UzntwtVGTw38352fDg+sNKDB0IBxIDFkxnoACng
	WAdsPm4kbFbL4cCxChtIzUedx49ldsEouF9b44I4dRgbsmw/GcD+UqucZuJpfq7VD8sJJLuD
	hrVXci1OEjXcobFhZy+XXrnFiAqxJF8CLxO+KW1wPL1gIjAicaxkmzcJymXFJjKvOPjXZsVo
	6/G7rQgQxC0BSrcrNH6kVZct5PIobIZf9wgpHkkJQeCTmMzTQVcuzyvkMUm7xkRhxykJytpQ
	1DuCXU7p4geesO7mO24oB+OHz0RHo3FlDdEikGgP0plbWwRoPI0ZRItgWG2pP4SSkBtDD8RB
	XLtFR7ja3aKTXKqC264/vU7sAo9zxiZzqQVBPxBuCulTAJf1C5zmvxeqxdoKlhDVxdyY8Ugi
	rZ1/S3tGLhKczBzVKh7931lIV20iJjs8QnZ/gY+QoMPH2+z3/DFdcYeZqrjQ09bo7/oMGW10
	kJihsbjP8fX2CwwTFh0pMUBLbpajvb7Q5Oz3AAAAAAAAAAAAAAAAAAAAAAAAABEeKz0=|
	v2-rsa-20261206:rsa-sha256:mPP02E8flZMWfa0VTM1o4YsfT39ac+lBn6/OCV5WDK7fCGy/
	CpcpqFhzYLwJ/drqIt6gLoiSJH5S7snFEC/u3WWjDWC8wJ7DxI6u2+8+zyjm5QM9xD4xJGa9
	iuwwqNeSYo5N1ljyA2mSbEqP3uZ/xp2xwPZ3dhEs+sY78+aHttqLcX0HJ0h8gJHRBBFUa+hi
	kLPodXREEjaYFzK+ZyfrShImAptX39pL27rl27CmIYGJ92NPZ4jHsPr1rFTANzRPkh1gnepZ
	c1HMzchGsqb16iF7Ud5anuWCduHvl5OdLf4e55Z8BwhKbKyAr5aYZhOczBYElnpnt4HFRMeU
	7yQxPQ==;
Message-ID: <746842e9-d97e-4046-842c-ff17f5e46510@mainlining.org>
Date: Wed, 23 Dec 2026 00:23:34 +0300
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table
 properties
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Bryan O'Donoghue <bod@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-i2c@vger.kernel.org, phone-devel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4>
 <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
 <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Content-Language: en-US
In-Reply-To: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On Tue, 22 Dec 2026 21:45:55 +0100, Loic Poulain wrote:
> On Tue, Dec 22, 2026 at 5:47 PM Muzaffer Kadir
> <muzafferkadir@mainlining.org> wrote:
>>
>> Hi Krzysztof,
>>
>> Thanks for review.
>>
>> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
>>> On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
>>>> CCI support for opp tables were added in this commit:
>>>> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock rate")
>>>>
>>>
>>> Hm, so how was it even tested if DTS could not have any opp-table
>>> reference?
>>
>> I can't speak for that commit. I tested it here with the OPP table
>> from patch 8, on GM 5 Plus (shamrock).
> 
> To provide some background, although this was not the primary
> objective, the mentioned patch does indeed introduce support for
> DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
> wrapper to set the clock rate, making it DTS OPP-table ready. However,
> dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
> defined in the DTS. In that case, the available OPP rates are
> determined directly by the clock's capabilities. This is the
> configuration against which the patch has been tested so far. No
> DTS-defined OPP table has yet been used for this purpose.
> 
> So it's important to double-check that the CCI bus frequencies and
> voltages are correctly correlated/applied (e.g. by inspecting debugfs)
> in regards to the DTS-defined OPP table.
> 
> Regards,
> Loic
> 

Hi Loic,

Thanks for the reply.

I did check the CCI clock rate from debugfs before sending the series
and it was 19.2 Mhz as expected.

But I can't say anything about voltages as I don't know about it fully.
Where can I check the voltages?

If it is unwanted I can remove this change from series.

Best regards,
Muzaffer Kadir

>>
>>>
>>>> But wasn't documented.
>>>
>>> It is one sentence.
>>>
>>>> Document it so we can use operating-points
>>>> on cci.
>>>
>>> Explain why do we want it briefly. We do not accept new bindings just
>>> because someone sneaked in via driver subsystem without review.
>>
>> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
>> each rate needs its own VDDCX level. The OPP table describes which
>> level goes with which rate, so the driver can request it.
>>
>> I will improve the commit messages in v2.
>>
>> Best Regards,
>> Muzaffer Kadir
>>

