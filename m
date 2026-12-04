Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393500;
	b=RU2JXijBjTkBDfE+heVW7OVNrTicd7N5t9yYgEGdjCbGs8BYhXRHP6egBGFD+iCkC/v0
	 9Yp8f7MW7UEMOZfUgkQ+d+YROdQTqDIV5Hn/xFWcsbQ5ei5UnP0Wb6Vd/p8xuunBKAFoo
	 cfBgimgv7rgxEEuSFOSBBtHyBeV65gbOZ0VnyEt7lUAxG4n27ssYUEZ4j34PwEZ3ehakx
	 KS6rTqWKzjPm6I/XSNF4A61xxciuF99ZJyfzIIuMqBKqpi8syfJCWiZD1WnQjjkSK4j0e
	 UdRMJ++TBA4styW9iT6tCy35hSbo1N+XypSu93X1jMR+gCmYayRxU932U3rOewp+Gmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393500;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=C8JoH/6UWCVtlH8XNlaXR5/ViDdR6g5P4br5wVkIIbQ=;
	b=WUjUrtk3q6QfBrrc0XzjvJ6fbVAEUYDwBSVHEmuhkUW8e6FzngHy09NTzWVrzV8AQ92t
	 JreVzYdd4v4LRCXoQlWTBObilf+xDDhiPLSGJovQASp5glgB62+TwkC5MtKRK4ja9lPIa
	 UX3jsTiG+aep7QwLa/WtsDCfMLmXAsZbWTeM8NR2occmOoPlmBZITvT7TKFI+zOkjSv+P
	 +qMp5xDQj8UM8E0x8Hh4ocuh+UsbcI1tNeluvkvyonuUsXO7OMrn4W0joXYkI7BEjAQnc
	 xmbYHIJzNloFeGfURBdNaoshlkBFWri8mc07nl3tM7pPN7ooa6/bEhRL7XPjF072BVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dfqv0NAi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.36
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011036.outbound.protection.outlook.com [40.107.74.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3801606A322;
	Fri,  4 Dec 2026 14:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3801606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dfqv0NAi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eyIg6r/K0/aDAXTfBeu5P2Q9NRxNNHzYeSJTUtw1Sljfz7rKQ2Z2h157ChGrlQN40M+lqbdk+jxpcK5p+i2ljLl9zcbbmqI7GK41d0a66luTxpsFaq8mzOWS9/O+gPqcLb48pEtnuxr58UfiE7HUm6YmXuVmNubl8OYRHoqstOqTpjokQenCvselkqIEhgqnOvoamDiL3Ae0kjChegkIvFncjb0w/+UZnQM87fWVHrpgdflyDhdq/dDdxge8Khm2GTfpuWW4YG8qudg9XQaqs4xCZh3CpK48dwxN5BF2JFMbTVykXLblrlo7R94y/KqZw+nbrPa6Z6nD2qpmRW3biw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C8JoH/6UWCVtlH8XNlaXR5/ViDdR6g5P4br5wVkIIbQ=;
 b=r35Q2LV76sjYLRPLrQXJwpPKoOZjveyVUG6yl281+4cyToef+WkIs1hRV+LgaJa1VzBAFkpAvHnae6K544RtW59GOxa6e9GZbr0F8nMHhPwNeggaA4md83wkPfgFB4DddDOSpPhm3gRRdeqIqnd+AQbX7NMrTvNiBiFCvs81HBg9T2guZa7nKYULs6kdx6i9hUU/i/Fmv9OPP7da6eIp0Y6qLG1HKPn1QdQRFAFYYwjNmvxpgZ5Rlx7MdoRwahlsHYHIl2k7poptcoZw/8EyMPMEpFH2REhXhs5pncqdDxcEWnvd9Ba554RSxK20jMJEDpJ5UBXMOPdLSZkMlGz0qQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C8JoH/6UWCVtlH8XNlaXR5/ViDdR6g5P4br5wVkIIbQ=;
 b=dfqv0NAikcIoe3Rtt/mn6Jifo/EAfFJFVZPKn84jDhsRijszh6nwym1B4cX6T46vulqhCeHwMNMmGgZ0o0n++hCnnYa7avY5D6uVmwqwFTaqz9l0ImD+VivZcJo8T8CEF2JNPh988l4otM6YT9KdKgvROafGAwjC3073uQcm8Yk=
Received: from TY4P286CA0014.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:26d::8)
 by OSCPR01MB12657.jpnprd01.prod.outlook.com (2603:1096:604:340::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 14:11:33 +0000
Received: from TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:26d:cafe::22) by TY4P286CA0014.outlook.office365.com
 (2603:1096:405:26d::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 14:11:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005020.mail.protection.outlook.com (10.167.240.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 14:11:33 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (deu-5cg1076prj.diasemi.com [10.24.1.38])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 8D5FD3000245;
	Fri,  4 Dec 2026 23:11:30 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: chris.brandt@renesas.com,
	andi.shyti@kernel.org
Cc: wsa+renesas@sang-engineering.com,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	andy@kernel.org,
	geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: [PATCH 0/2] i2c: riic: Fix bus barrier timeout and post-recovery race
Date: Fri,  4 Dec 2026 14:11:27 +0000
Message-ID: <20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYO1EPF00005020:EE_|OSCPR01MB12657:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 02004f96-aab2-43d9-0803-08df5210803e
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261021121427099003|261026140227099003|261021123027099003|10067099003|261102123227099003|261022105027099003|261009223027099003|261009220027099003|261009221727099003|261009221227099003|261009223327099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	fObigoVltRB3Yscws631pPbfyjIkKrR3w4yuFFcDcgJx97DCJ3rHu8S/CiOeVWDULgDQb1I3z1qnly1XTFXWt4BA5/UJBDVX+i9kq9McGTSjOy+QwUnPLOcjwZBmtEBBjcSq+8PwuM38Dhz81sPtCNMqjbjxqabXIbR5UOAUywiwPXLoHDRJzd0bwPZ+GZzxCZcve+4tzh1rIcDmoGaF/GypBv5OgGjBmqIGTUSkwZdA0H8Z5HTDBGy0anw5+/xAYqAEyxeG/bC8oDqiBRP+4LpbdQ+gVrFEQKNS7KfBFh9ui2JRFN41Ou0GB+R2JRm0sjtoZJQLRlpWlIUJ71B7tdkCpY7KwKmIIUhEh9uBEta+tiEjfkt9ZFDs2MJYUocoJ3HBXFjvXCze8Loomu1xvE5I6ToWJ2Pvkc++3r/AekVPLGu87vgpKq3HSSa5B6JeLCkdugoEUhLg4TZXrBP2e+DKc/TZdske8LJ3/Os/ZdKamYV1R6iJfncA19HUKsInH3+9dgKQH+v26g0TG1TqexgWKowvSVBkP7ua+nRS892d8S9MxV07YEvoeLycoylcjUM3MPqsKpBYfXH8YCG8UQyHFnOf5C2hqpauWAGZWbRk9LAmM97Va0OyA3L+cC5jcNYN+LElK4/myLfvn1EO8DZs0An7JC6/8lzXzdIOfse/XEFWoQgRMUuFKVdOyu93D7yYSYrFpl+5WWxqR82DLQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003)(10067099003)(261102123227099003)(261022105027099003)(261009223027099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223327099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iQR1Q6y4qgu1UPyw2QxU454Fg2ecn6/DbaVD9tz1s2O45PAcAqK/0scwGI6xsYLub4ApaD7NuEuQcUjyzhbd6VmqOHBAjGjJta7YggH8uxEBFJsoMVgSxqAQusCV4kwFFM3TZ74SYgTXz4DviUVXU1JXK2Hw8sxZvcf5bT9rqocKuW5ebvd9pjn6MvW96EFA/JjZ7NK4GhxqhjhqomIEtvItPLvp78ViMtdc1GTslCaFQfPcgoBaBEeQcMomq0wDU26dO2lh9cVKAHS3X+p0qGmuLVSkMHIaG/CUNxDDnoyWrXictT1ewCiNYJHvo7YAusqKxTx8FgHN6nkRmEIBI7L5YMH7JngcZ8Op4AKYA2m4T+vVVyyt1ZG5EtzYXjfkxmhTQ/iaGX17GVvyzzyljAT7T2JqIEJo0mI99WfxCACIz/1j7elfWfVq/x8nKKr3
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 14:11:33.3894
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02004f96-aab2-43d9-0803-08df5210803e
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005020.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB12657

Hi,

This series fixes two problems in the RIIC bus barrier. Both are in
common driver code, so other SoCs using this driver are likely affected
too, but the recovery scenario was only tested on RZ/G3L. They were
found while testing bus recovery with the GPIO fault injector on the
RZ/G3L SMARC board (RIIC3, DA7212 codec as the slave).

Patch 1 fixes the BBSY poll timeout, which passes the adapter timeout
in jiffies to readb_poll_timeout() as microseconds. With HZ=250, the
driver waits 250 us instead of one second before starting a bus
recovery.

Patch 2 fixes a race after a successful recovery. The recovery ends
with a STOP, but BBSY is cleared only after the bus free time. The
driver sets ICCR2.ST while BBSY is still 1, loses arbitration and
BBSY stays set, so every following transfer times out.

Patch 2 depends on patch 1, which adds the microsecond conversion it
uses.

Tested on RZ/G3L SMARC (r9a08g046l48): with the GPIO fault injector
holding SDA low, every transfer after recovery timed out before this
series and succeeded after it (10/10 runs each for a stuck write and a
stuck address phase).

Thanks,
Ramesh

Ramesh Shanmugasundaram (2):
  i2c: riic: Fix the bus busy poll timeout units
  i2c: riic: Wait for bus free after bus recovery

 drivers/i2c/busses/i2c-riic.c | 38 ++++++++++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 7 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.53.0

