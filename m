Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646027;
	b=RqRBTyfA8sLMvIZ84kC26OcBRMyYbwnacsugnEsmXP7/gNOOb1WqBRMkCdM9gg7B815L
	 bpIyqjg7c6BchI3qoogvQpqJ/x2EhENv+nBzjNYwfOzXTLRsAbrtWkLALLPHa8TreqbCM
	 z1GS6FXPmmHIhuzVEJNGkHYhh+B4iRPZd73/uIt+pICvY8/ZGa2AmSBMt7sPS05YgxwM7
	 QdzNuwAtyD7fnRDklKttVvxozEKowpk4/mHFDwW4BCd59G6Rp7gyd7lVSCiysBMqGrTcj
	 xwDqNuqmzlJLNwWC76zUExEIYjBdFduV+w9x5Y+tLbHZFeUoMBjTuQC9UJ2hsTXU8Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646027;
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
	bh=C/Rju7tHMEuxpUMDHonzhSn5sicQ8fsvpm8Jlal8FEU=;
	b=NbtdzmXNQqDKH4cdm4wjYda5ExiZ3o/DUSprDB1O2KIMZN+aNYRCHUlX43jMPbdGUxku
	 Fjf/rgPtE5lqj4zFfmCrCKpcUBD3xQS9OHI9kaa11/jlUKG5cHdnwKzBTTusoNB+5isMJ
	 IFPb8Qn5p7oZ0n4M4mMcDG0LSrWNUX2j4pxNI0MfRtWvOMIPpfUrcCBcxHxFJwfPqqq8g
	 20cHSZeskqsV+KexHZ+Cz4Bjq/xp6uwFuIB1Jt4BpYUIam9nxZ5qcunyurfzkFmCQxAes
	 G1RiNwY9msB0HiJYZ9jK3LLRw0ZhDQ0IYP9vP09Egw1P9IM/6EhGopEJmx2UhQqsOtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PulkzB9u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.8
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010008.outbound.protection.outlook.com [52.101.228.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D76606A32D;
	Mon,  7 Dec 2026 12:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PulkzB9u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XsuVpq1rf27DYbRxV8oynu7i9Dm1CX4pUELhQC+TSdtoRw/Nu95WSzxwnQQLcxXI+OU+pfDIyDTIAoM19tQRlvRA7I0cCO7kvvw+/AXHFZgk9xtdvi5pR4r9YIAcQRT6PhjyMh2l2xQwSYl/nrhqJBId647qM0iZ6kZmHK839dXeAoRxCMxvoL5uJlFfY7uTHHwiMmJd1w1qQ0jhttezN2FIy9Ok3Tbuh5zC+rvdI6p3iHlF0sjfMPGORiCEGOEQMUUKiOz8wVDEdNHA5oixr+vwQCWuN3I2Y97cCeJu8SMYRyjElGDL/zWg/8tE2gfv+EalmrHf0eRpZi6Mi8DTEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C/Rju7tHMEuxpUMDHonzhSn5sicQ8fsvpm8Jlal8FEU=;
 b=IHHSCl4eMAtAji2Z3bpLPMYm05a+NN04mH7lErtTyEcZeIN3R9MFKSTSZVQvPPJtQ6aW/O83KwXTu+E2YQWv3lzdWVOIymZRVUIzdrNzfptVcQAED7fyyhjSEQCBVgfEQ97rLQ2qqwuad3G4OdGkHSp38p4XEaux+kVQLR49YrOcN/8QsNp7rPeuXh3ldPyTSojbfI92DMT/3h2pht3CRyFCgsoyXdLxAlOEplvM4ZwT61YeTi6K7znCkaQMHVz+EJJN4oWPnDhK1CqAqk0o1k1adRb+WfQ9G1BTMQxm5yAy6JJJ3hcLUEKpiv3Fo8mHJuzSykJUGLoyEWcEERvLcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C/Rju7tHMEuxpUMDHonzhSn5sicQ8fsvpm8Jlal8FEU=;
 b=PulkzB9uwOy/wFwGQ9MtC3cLYcsSnf208ryEe/02P699T7PYlrYf2ddr3+5uTBXB9K31NHfpzW7QKa7jYGOfYiSiH9gHc7CvPj8lF9UIpOPiTwoupSqnKUXExYxMH0+z9Up81KAt/y7CqhBeTIJ5aVXP2VqP1TmzOU50NSTwVpY=
Received: from TY4P286CA0076.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:36d::10)
 by TYWPR01MB11963.jpnprd01.prod.outlook.com (2603:1096:400:402::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:20:23 +0000
Received: from TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d:cafe::80) by TY4P286CA0076.outlook.office365.com
 (2603:1096:405:36d::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 12:20:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005022.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 12:20:21 +0000
Received: from ramesh-linux-pc.adwin.renesas.com (gbr-5cg2238q9s.diasemi.com [10.24.0.14])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 307203000246;
	Mon,  7 Dec 2026 21:20:17 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: chris.brandt@renesas.com,
	andi.shyti@kernel.org
Cc: wsa+renesas@sang-engineering.com,
	claudiu.beznea.uj@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	geert+renesas@glider.be,
	fabrizio.castro.jz@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-i2c@vger.kernel.org
Subject: [PATCH v2 0/2] i2c: riic: Fix bus barrier timeout and post-recovery race
Date: Mon,  7 Dec 2026 12:20:14 +0000
Message-ID: <20261207122016.153186-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005022:EE_|TYWPR01MB11963:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d1940fbe-8595-4b64-7af2-08df545c76a4
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|11063799006|261009223327099003|261009220027099003|261009223027099003|261009221227099003|261009221727099003|261021121427099003|261021123027099003|18002099003|13003099007|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pbVJnqQ7R1CI6uv46cy3gQJd/sXA/2I8lvXR2/xoXObVjaqMIpga/knFh8Vtv8DEPZf1DxbkNJqxtdCd9N9+iBakxUnmrJweSC38jSHj5dFWEGksawkq5TWrFWkAHXFB37ydRlJX9m1qmSJO3Hm783YB3Lln/VSFg+0g6e8RgR7v1GVn4waq7a76ERo8MNmhUPPxArZ8PIoWlMIgt2H9pXN0gavjw1iXUx30h7N6jnz1ORdEfU1nZV8J+1QU4svVHphN5Cdf2zDWEq+sp6ExFalZcJNzUExJWCqKrzmMLeKXT8wMW+KDvzZfUkLz4mnGZV+iIittLckvQ4S/AornqgQYTPn70dsExnyK/MKwbxXmMt5P6kQQbuTNFIsjDKoyEkcZUYmycjHZwzOzUE1DO2kYnuqj9KtXFm/b2ENk2sSBtDuP+gXnikDWkT5i5Qsf00EnOae+cagGOvGsY3kFvKMUNzGvm33T+7VXtZzwAPe5abHRJ7cEwmN8J2Bl8TaOIR44omxsr8Zs/sKXnoMWqaeqid4cj6awwcYMDYpZSQd3/7jl+hjSZ66veC0fSucnuykP9r2YW3+sZz4ZBLCTQi1Dh/eE2WRRTr0flEPH7TeHCSRu3roJ1ejFMQBPmle6ZqO9uhGwkrFPEiRoo0FQdOWZHI4+skq/+p29LKLMYkc=
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(11063799006)(261009223327099003)(261009220027099003)(261009223027099003)(261009221227099003)(261009221727099003)(261021121427099003)(261021123027099003)(18002099003)(13003099007)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	McN61fODNCc69/BuC3rG6uTBlFy+k9PPO2r001DbBVCdkgOWvwqIeu4vFKNWKpOuloPXjZ6FQ65wW4WHKxbzInx3hUQ1Cj0e25P6kDh9JGnF4SrusYDc+bTlagQLLCwqXr+yKPBzey1TK0UyRelSkc+j8RuvmFbbyKURUosO6DBe5H3LbPl5rxWum/iwgsFnyt9zpBNE0FE06pYn9uWZSQi1UIweTCYD+u4qmm3V8RqKn47Wy2De0+Wxef0YKcwJvzKI0zRH/KBb6QsE/DjE79k6G33jC8q0QSJKmvgczqqIYdmUmWaK538vfiBj9/36WknWeOPlawp3VmaIziJa9JcitrmQmaFuIhzKraOeaB1mf5N6B19k7g8HGmL7lotEHbCYUZvTJMurQvlfSor2T+ndSAcJkB2PZtvxUUb3TQ2HUfkc2fEy4Zon/TbXB7hr
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:20:21.3604
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d1940fbe-8595-4b64-7af2-08df545c76a4
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11963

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

The sashiko.dev review of v1 noted that jiffies_to_usecs() returns an
unsigned int, so a timeout above about 71 minutes would wrap. I kept
it, as i2c-rzv2m, i2c-cs75xx, i2c-ls2x and i2c-keba use the same
pattern with the adapter timeout. A zero timeout set with I2C_TIMEOUT
already meant an unbounded poll before this series.

v1->v2:
 - Rewrapped readb_poll_timeout() arguments on logical boundaries in
   both patches (Andy).
 - Raised the poll interval from 10 to 100 us in both patches, as the
   poll can now run for up to one second (sashiko.dev review).
 - PATCH 2/2: Stored the poll result in ret and added a comment on why
   -EBUSY is returned instead of -ETIMEDOUT (Andy).

v1: https://lore.kernel.org/r/20261204141129.65937-1-ramesh.shanmugasundaram.vt@renesas.com

Thanks,
Ramesh

Ramesh Shanmugasundaram (2):
  i2c: riic: Fix the bus busy poll timeout units
  i2c: riic: Wait for bus free after bus recovery

 drivers/i2c/busses/i2c-riic.c | 42 ++++++++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 6 deletions(-)


base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
-- 
2.53.0

