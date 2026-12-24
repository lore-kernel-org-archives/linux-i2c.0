Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090988;
	b=TALtoTrA35F0n2NiZzs/2xlBva4C/NWk1CJW9lrCNm/YSDm/p1FfciRmnLnOVAh7gjIw
	 GzWzvhubdCY6aRPRpXkAfVq4tZdhCgz9nseLXiQWkUFpDCR3f+bGXu0V/gGvNdvPtufhJ
	 KtiaOpXjqXqT3urlNcZmaRyWgCX8v4AXw1s8JlysLZsPhVqD3oEDlMtKMwf/1CJukHenc
	 TS0QwzoFv4zgXAx7Wca1OJlN/b5bLGGZ+FC4kaW/cq3dk/6s2BL+LmZE9ljIuvsc0K21N
	 msHQQaU14KrfmQwxUDgi8a9wLw9nFevCOcJ2Z7zHEgCG8KzR+Lvaj3eYUX4NIg9yXWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090988;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3xvXATO58BxjVIAiYDDK2qwrYUioD66X8eC7Z+AWG6E=;
	b=uFqe1zbhyUXKpxDfrOaj1babuSKEn5kZMW9yPsnLkQCweMaqFCAiWuiu/SM3GvcLBNgc
	 vHDzVe6jpw26DIF1gjNjiKzMKYumYvgHXjLb7fpqKCm1wV0taMKwCV2rDJBKIEzZM5BfX
	 uxhP1qn0h6FoU1l77XwsHF77aNBQHGgRJ7x7O1WjE/0xVNzp98LqsgkZmhYp3W1Qve9W/
	 aI2+C17psxi2rMKb67wFHeb9f/qeUjDImNgCBjNuKw51aDHByxukTDIcDGcnSJ54Cloee
	 feSCNo/gBk56YQ1hPjbE1D6xM/S9syMsgVhIOKZz0gBoiFOF2y64iWjvY5puubkbTtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=ErQx9FxV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.60
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010060.outbound.protection.outlook.com [52.101.84.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6AE606A31A;
	Thu, 24 Dec 2026 05:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=ErQx9FxV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=heZ+mZmrJJhsmRqbuxvpNiyCefnXUeWWVYfoLwdGDz9iIjdSebhzXvbFqK2BDgVGy4ui3N1IqbL4Gx84v6MaF6NJBIuhYP8MZkUWl3OeQN0QZcLY2ZcJJg2mQr8anLq5l6nQ+kryU04TgVdhWgiFSEWByYMXg6hlEasAHYlRljquuTHfEww6Of6d3zm0FKJlpLeBgObNXwXZl0ugDhziZ3G9GpBbtC2re+HHL7mmAiEPZIVq96igoDAjDkoAHYBjiIorSIzO24mxFchqycBNqanCGZ6Ax8d2x2oLgxe3ujMwRFYf0MpCMKDrcJwK7RN5I7ZUm/OFX13767iXuZG4dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3xvXATO58BxjVIAiYDDK2qwrYUioD66X8eC7Z+AWG6E=;
 b=cD3hf+4CA+JLxqigOo3yBW88QLKpOV8c/KL3Y2FUcng3x16223dt8jXfaDsWe1AG7yDheKwL3WRQAQ2jdN869vO5qQ6Bbm9KYXTuEGveUh3whkPwVIJGdqwO7CBcZ0aRen44pJXQ3Ct3G2inT4NzycfQPV+ZJ1kpSeQPQutgWr1WoFo65M15wcAnncqyysjIMjsJCTCFXZtegH8gn391ZgUfzlgPXoOlOtr8gYarfFp3xicTTMNXmk91L4DDqIz+2tLLul4DVmgAzf/IwM8YWG9YOVtLZ3qpkFvAJKgOrn05z7/lr7gmfQQ7JGyQOT6yAZygB9ycDqfaRKcy0LkBZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3xvXATO58BxjVIAiYDDK2qwrYUioD66X8eC7Z+AWG6E=;
 b=ErQx9FxVCDpnCa06Xnjn9gPc+GWo0HsdEi9ozGRmmEmyN2frwXYg2fDoKb4dgh34QmCR+ZwMQPveOn0CzfW8LQ2JERLlAv1sKO9QS965kkU4bGXkCexJQbUXTpD+LhOTjDVNrbcXQRM8EKScOz2rKgTJcMWnTxXmhxIzAH0GpBQ=
Received: from FR0P281CA0092.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a9::13)
 by GVXPR06MB9679.eurprd06.prod.outlook.com (2603:10a6:150:1e3::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 05:43:05 +0000
Received: from AMS1EPF0000008D.eurprd05.prod.outlook.com
 (2603:10a6:d10:a9:cafe::8d) by FR0P281CA0092.outlook.office365.com
 (2603:10a6:d10:a9::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.4 via Frontend Transport; Thu, 24
 Dec 2026 05:43:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 AMS1EPF0000008D.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 05:43:03 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 24 Dec 2026 06:43:03 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Conor Dooley <conor@kernel.org>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus bridge
Date: Thu, 24 Dec 2026 05:43:03 +0000
Message-ID: <20261224054303.1351127-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223-facecloth-delusion-eb7d3a69f4a3@spud>
References: <20261222234237.4193143-2-johannes.schneider@leica-geosystems.com> <20261223-facecloth-delusion-eb7d3a69f4a3@spud>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 24 Dec 2026 05:43:03.0419 (UTC) FILETIME=[A4A63CB0:01DD9369]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000008D:EE_|GVXPR06MB9679:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ab27e190-706f-4bef-63b6-08df6180c743
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|261223233116899003|36860700016|4143699003|56012099006|11063799006|18002099003|22082099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gb0sMRFyPJLB1ACVIPbPsAPlmOf/MUW2BmQWTBC7s4fJT6YRbyeRLfQE8bbQC9noj0TL4jdUdXF40Go1mOarGp+ikF5eqXbWUBiJnnZBm5ut7Wm2LTFKpaNgzKvqbMFLA/PtcOIerbxzeFAzCFQgQLT23xwVzUcKVYIhogOKVAmTo6Z+3QyUgXen8CSGdq88foCXsKbtreVAA5m3kRsgDGWFfDvx7fiAKUf7i1EqH1Q0+wBQ4EablJaLf3xiLgxIKn9oUBuHMF3iRdBYvLtyilc3X7ECFcncyw+t2OsxiZMWsxNIF9PbHNYcED+ZLUPSrEh6ycdh/9yOEMEf1C6jcvFnBbFcrrOa14LeQthWPXP6er3khBFHtSQ/edVX4TUtODH0AdPn8+CQCVaTG7KEZuKidTlCgmm6Q6TZnSY7tLPzRf+9fDPNuvAQjMHnyqJVvXqTHr2EycKvPFhVX39PsdYf4FOGwZ6Qfpm0+zSJsbS5symFF9Q40pV2CoLv+gVGUXYktPBhdC3R8UiiVFoc87IyYYZCBDRq6UarrJ0TPnarUqgLMpugV8y8YG5NXMhUCxaLrN9R+1aVUWBbBYmfMzQ8QYfEQbqXIzFxU6BtHp60WVCn0qMm0E8r3cQOk2V1VECWgH/7vH/wtHShgV8KQ0pwKsHlOjS20SVkzD/mQTS1QP94th4DPAbh/XK64zNkPibasPpkwyNLMHTg4oRDYQ==
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(261223233116899003)(36860700016)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cksN90ntIcZirhHJElO714YUMw4lwMx99DB6O2QWXuGReqU+7336HQE2onxxqZ5y9L1R3iqA+vJW/C5/RAszHLi8AJ2x64ud4kQWIUuqvv1ALInj7IQT8QmihhppLguav5MFeRYsLZ1J9kWN+VUSERQV0JgUu5ZMoD0yWWLi7ulazkdnt4FHG8/nQ6mEJXewAdKJIoL12FeAjgSza5Xo67Aw6pU8XYo6uLWLDPUl246rYsvu89jLc4soRg04Md+uIFAdsg4DVDBElE4HmNbLMX/7rCCR7lr9RB2xy1/mxfrcsQXhMNm0ed+gdR12GjPzkYKfqkVTEhi+mYAuxYPzyKgyhuF7p0ylnNxwm1IVwjELKsTLtlVN8RWB59gMKEtiTBGdwG2h1d8Eb4Ti0k78Pa0zuZhybxcrS9XDeUJ/f6Jd2m73YC4lh5PTzmff5g48
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 05:43:03.5750
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab27e190-706f-4bef-63b6-08df6180c743
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR06MB9679

On Wed, Dec 23, 2026 at 11:04:34PM +0000, Conor Dooley wrote:
>> +  max-speed:
>> +    description:
>> +      UART baud rate to switch the bridge to. Without it the bridge stays at
>> +      its reset rate of 9600 baud.
>> +    enum: [9600, 19200, 38400, 57600, 115200, 230400, 460800]
>
> Missing default I think?

v2 adds one. max-speed is now a cap with a default of 460800, the
bridge's maximum.

>> +required:
>> +  - compatible
>
> The device is pointless without gpio-controller/gpios-cells, no?

The GPIOs are always there in hardware, so v3 makes both properties
required.

> Also missing supplies for vdd and vss, which should also be required.

v3 adds vdd-supply as a required property. VSS is the ground pin, so
there is no supply to describe for it.

Johannes
