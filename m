Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598523;
	b=qfqs35PtlJgs3f72mbc6KkbcFocjON6tW9PemW646ZhluUoDodqUeltFXf73DxxFi4en
	 MFidrGG/30AzVTNahkMoQbv1o5g/gTRk7s2eMUBjWDkoLJp8iuUwZbo62/isFfMdNyLZK
	 vDqx0S/P+NSNSR9lW4b8c7ypZ5H4ZbTcMq1f4dfQKCHbwoC6bcjK7xg3h0ciP+I7mNqu9
	 /QO7dD64C+CfYxTf2+xOvrDhg8Q5vFS0qBHH1s69bJA5jjgbUBow4aVwBR37wO6FK3qkP
	 oL/89ZJufxAMtWDrWsQ+Wp5pzLlwuyZGFHuxFFt71+MdVWMVnL2sOUd27dRvr0XnNVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598523;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mlt0Ma1DD4O9oC+YoZSo+u3qpNw8M4jlyFzoye6JzQU=;
	b=2Y0DI3ANtlOrlBZbs8Hgi9UoSeHJ49NU+kcWWZ1MHDd8Q9S7v7vWDoBm+BDX6wY9ocl2
	 YzWc7Ia9dAWEvR3fBfQtoix55H6QT2bLNiJzSKv6hpZ3hNpaBKrRQEXE7V/lZahZ8+bSy
	 C7I4kmXKrYsruZwRsfaiJ7tXJQMLKraSpuMSxcA4hsBE6T+Y91Bl1MymF6k+HEzqZXwri
	 gtxp5JhIVDtUgFQm2JNcNjc8Vy1K97JVQ4PxhVcs2NmGzoW0ANNc4A6+rugBLuXzO6yTd
	 I8MU69dBXCxMJOiPFKGdp/7FpP5ZyafI32bn65rlvun8+QaZ+Iq25wmxHGwXC5sIErA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LQDMyU6r;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QBQIdr+o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D260606A69A;
	Fri, 18 Dec 2026 12:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D260606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LQDMyU6r;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=QBQIdr+o
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgcPk3535089;
	Fri, 18 Dec 2026 06:55:14 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Mlt0Ma1DD4O9oC+YoZSo+u3qpNw8M4jlyFzoye6Jz
	QU=; b=LQDMyU6rOHctKb6IWAJsyEzPL74En3iplHdBsxgQstXvyywvH5R8OjHQC
	39DvIiuYv/TR3FFqAR3nVFm59xSkULOaFiy3n5kW1YAKrTo7yidfxzIO6GVX5TK+
	iCYdpzsEkaWEvabZ9dUas1Jje2cECSpVPeUqPk2ShnBo41Qo1Nj2/I8a/SmJPXkg
	/tRr2uSz9twwzzjrDiqyiUTAjFcsulsYmktSQlpM3A+tT4+tFT9lM/zQQsnaFp9s
	ObBK+p0CgqPxcVplAO4NXBicuX+v0El/ksur91UIDvz6ngVdpecLJfRzgKkW6a0m
	zLmPNdhkBb5udQpze3gUwtdAQBCCQ==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011002.outbound.protection.outlook.com [40.93.194.2])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jn26yrtb2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:55:14 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cn+PwRWY4SOnW4HiRf1LOIr+X3mT+uwV8X1vBKoogD4qngOOFTOjYNjRxkKNuIDzluPvFKhpoYEvPZD0WPrXuou6kUanjfGb+d+zANQJ0GL8hHP2jkKGgWdd/ElqQiZy8cm9TZkbocORiU+2yyY4HPnt1lmbqeuUUGzj/Ft6CFuRiZ3pnfAoSb1K618hanCU1LGqgkXSYR3jEBlvqWWKBFLwQwpA2Tm0ruXJAqC22I2pRY0szGWshxdsDxlprNZXpoevPCoiUSMgx17a0v5EoxIehvVjkqUUG6c6HDMmVVF+EQ9fK4NySIZ4ti53FVpPZEn/KqKQ9YE5dm0ZqeTAKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mlt0Ma1DD4O9oC+YoZSo+u3qpNw8M4jlyFzoye6JzQU=;
 b=mXkz3t1QGtYzBn8m7t7Y9DSjQOb00Fg+fA5Y4E/z7TKilcg5DLh8LEU+O0tmW44hzxE8PMxFAxUPao5x/4XUpLJopl93FIocM6lTZsip/WV+Uk6MDoJOmEutYhFqXhKuA5wg4DOtLkiB/ZPW+7vJ4eGXuzQjWdgz6UfKl1rI12qOqyvz7PZIFbrUazETza7DtZ9vu4JgonEVeo8E0tEPd0jNAKBehuvvKHdOFhP9oeh6fBLG8iafJ9IBSnMO9I94q9Knh5xsJt4dGDoG+ZgMkiRo7RsxMSTEu+MufKNcOH7NfnISKzCHZ8aiglmCZBkkJkvIc+ZnsRpvaQjLLKKRxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=starfivetech.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mlt0Ma1DD4O9oC+YoZSo+u3qpNw8M4jlyFzoye6JzQU=;
 b=QBQIdr+oKw87cWaToIacIA6Jd9Aif+n7DQNqwJXY7CPPeyhkjKt2uUwkEl/XBLkEsIj/kDYKNe2SIW5/GgAqUjNEnhM/kXcBmYsWYOxUFttDdw4J42+eU+XTXRmpeiGxCOF1rxcTmsMHERpGhNGfSMcSYhTRrjWVyVSPciqOhXE=
Received: from CH01EPF000C6BFB.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::bcd) by DM3PPFA09EE1970.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c3b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 12:55:11 +0000
Received: from CH3PEPF00024580.namprd04.prod.outlook.com
 (2603:10b6:61f:fc00::d3a) by CH01EPF000C6BFB.outlook.office365.com
 (2603:10b6:61f:fc00::bcd) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 12:55:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH3PEPF00024580.mail.protection.outlook.com (10.167.252.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 12:55:07 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:24 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:24 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 06:54:24 -0600
Received: from psdkl-workstation0.dhcp.ti.com (psdkl-workstation0.dhcp.ti.com [10.24.51.24])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BICrwaj3554166;
	Fri, 18 Dec 2026 06:54:20 -0600
From: Aniket Limaye <a-limaye@ti.com>
Date: Fri, 18 Dec 2026 18:22:48 +0530
Subject: [PATCH v6 5/5] i2c: dwc-adv: Support the controller on Arm AGI
 CPUs
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261218-tda54-upstream-i2c-v6-5-3d9453e0ba9c@ti.com>
References: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
In-Reply-To: <20261218-tda54-upstream-i2c-v6-0-3d9453e0ba9c@ti.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-i2c@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Aniket Limaye <a-limaye@ti.com>,
        <gehariprasath@ti.com>, <u-kumar1@ti.com>, <broonie@kernel.org>,
        <s-jain1@ti.com>, <andriy.shevchenko@linux.intel.com>,
        <lianfeng.ouyang@starfivetech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598438; l=2116;
 i=a-limaye@ti.com; s=20261015; h=from:subject:message-id;
 bh=FsvPAjxH6/QyAOiQbII036EWhcHpRUSstrc0gRQu9qo=;
 b=J7gVTqlq5JrNkAEF0w25+DyxZ3oIgowxitixNgGp7zAix0ieI+Gzpz1P0VFtpBwcMDrxoR3G+
 RsC+NCVmqEtA741Gwz+YK9XhDO/eKW4ShTQZAhTKy5lsHGoAd627e7Y
X-Developer-Key: i=a-limaye@ti.com; a=ed25519;
 pk=n08rZiCmdy5/1c6+3QoI+fu2cHoQt9cw7543u1YgAyw=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF00024580:EE_|DM3PPFA09EE1970:EE_
X-MS-Office365-Filtering-Correlation-Id: da08d682-06b8-44e6-9e42-08df5d062463
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|30052699003|376014|82310400026|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261022075727099003|261021121427099003|261009223027099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	qAM7a3MQTonpyNC4NQbBouz4yNn0qoad7QdTQs7tRtS7OodHeXdvLscEwSYtoRR8qQkw5XynfZZWQ44ODw4WCrx0QsX3l5lIvDI+ADmNXZ7bDS5YKCiY9b+tsRXICw5IazvJQgFmR2PzyfvHWt94GZrFO3bsL14QwKG01kW/ISfYrFIzWXIhX4Og7l2jFuQrf+YBv7rK8wWBL80mmWoBy9uw02bK67ld7928aQ3sqVeDXt+DUU4jq/CLyNDdHDLJr3TEPbmbJdlh4vVgfsigKHmu1iKMyZClcrC3ZqASYjg7ZQacQu8U9zyAPJFP678luR9bRRM++bNsN/FteBej84/OfcE1rBOVxK8Xl1J9yMgcsIB75S0d6VlvzwSWNWdo4tjpCrDrTL+0kel72fy+Ltw57HNUzhd3vbMskWb03+/10ZLGwQhMQGC8CJ4W9vyM/tTpdP9E160/qY7ysYVDA4znYqUiIRKHC0pSzaWIxTr4Tq7Ne2fWg5gnRo7EzNATZkFiaH6/95SqerTHtYHoW3YiToNJbUp9U2Kav6TS0DPAN6U8Yh6IU3AkaxAdHPgBh0hiV5G/C/L5fnVy5gsotDfLub8OCs78mfk0sRYLXgJfc373d72cPIB13jTAOv+sF/AqKmlnZNlX0zVZ89skXA==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(30052699003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261009223027099003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ufXy+A+YYo2J30CMURU6vfljaIdEzs02AUvfu7Sc1975kt80Gr5wX5Qk/LGcasl74k75xd03dtMjVhsQoBxfvQ6haj3yB+uZDZOOVRB5wJ2TCgwXWa38X9Cf2oCoQoOOcwwCqIXm32jzWtIqRJpwOX/5ha36Y8UMt2zaXg5LAqn0FjgUZMzN/RmSDTHH3gb5dFrTRrwzQPL0lxgtm76GcnF+adHWR/V62q7X3WHdwjWfdwfvj0jqeWe0nVeJ3BUZetdRhD9EkZF5tBzCeRd4NcZ82uQnlraqgJhMu1Voe9DVaud/i9fabNkwNj5fGzSRKMWjYP4FzH6//chWhfUKyrvVU1rubpY+ModMEwiHvl6OO2tpqgiatNvNJqWcylnaCd5ezAVX8ofgqYQ+3EtHf3Rj64Rb8tR9Ees60hoSA/5C8PtVo3Bz/B3XtaeiRTMC
X-Exchange-RoutingPolicyChecked:
	UHcR6l8sOn/6MWnGnAzEgJla2fHOUvVoOmU6ta+tL6dO8chzRrs58oF2WcYAZiAZD48x9LFEzsgClfkpr+vPMRn5b+9Evgpz/s6iT+QkkqhH/01FrxCSMXQHTqJ+KVmmrJc8Bt22L1645tChfoD8epWsv5bR+J0owndewgbNfYRNOlmUDhBbz2nBjRJodcynCiXhww2bheq0CU1mAe2i0CQEFjkkRgTYdAIXfZcm+RrSL+elMMX8DcLXHD0JvrsnbMhK9w2jxDQjqj0qRVu4OJmNJHFtjO89AUDP6lQ1tVEJn9dLDunOWFB4cFa14ywbbRF/T4BKhna/LRTa2ULzGA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:55:07.0636
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da08d682-06b8-44e6-9e42-08df5d062463
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF00024580.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFA09EE1970
X-Proofpoint-ORIG-GUID: tk5NYoMMt6okOL4e-YP-67DNb-76jX7z
X-Authority-Analysis: v=2.4 cv=OvfaWC/t c=1 sm=1 tr=0 ts=6b252d32 cx=c_pps
 a=QA4htdGqYz999Ta5EyqdmA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=vQa3sOlhZpPIPGKc-iUA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX9OjUGPWNbVZc
 YtBf2uU239VAx1xeVTrPgpapCBzGRObsP7nqq2paGd/LjiLt86D2sj8TaSliLYpEKGpB6v+hp7V
 zoAat6Q0gFBmoiGzjx4aO7eB0kSyE6JzEZgPFQF6liaeFeyKtVnomSKwVHE5fTnVwzewzJ6ptMV
 AnYAzip3F4jb5zWskwhx023EXCsJ2mdezcF2T2pXm7pAdjjeGnOJEoyFBC7Os9QqQEhHV5AOXIX
 JCudFGkGnj67RSoTNEPtatmveke88E+KUXXCU47uiE9XgNfGu0gMgascxRT1Q2xr6ZVTI827+xj
 +8CyydWGZI+NdWTbEu345+M7TJvpFd+bNvom5EeqUFf0USawF8H1t5ZlJBasun9jv6Rdf7xCykr
 FvYmop7h3LOdAxtuUcUla+6rcKXQUrbGAz//ZUBTWG37+lvC9wrXLIn3h9x2Gei8LTJCZ3y323Y
 kesnDmpvxdfMs7QcYyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfX+IujE7z+k+kh
 OsqPt5rIiOm/VZ28vEVbe6BVQktsBFvC9mqFHzj6PuFeRLm6bYt8X7yv64AmqCXQaGbOwqDNZp3
 4JViIL0CcPJqZuZtQWTGNFLySSAZhg0=
X-Proofpoint-GUID: tk5NYoMMt6okOL4e-YP-67DNb-76jX7z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051

From: Mark Brown <broonie@kernel.org>

Arm AGI CPUs include this I2C controller, enumerated via ACPI. Add an ACPI
match table and driver data to allow the device to be instantiated on these
systems.

Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Aniket Limaye <a-limaye@ti.com>

---

Changelog from original:
- Dropped the Kconfig change for ACPI dependency, since the driver does
  not *need* SoC specific support and can work with IP defined minimum
  fifo depths.
- Link to original: https://lore.kernel.org/all/20261210-i2c-agi-v1-3-619a45558b36@kernel.org/
---
 drivers/i2c/busses/i2c-dwc-adv.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dwc-adv.c
index 6ca9cca8ee81..c36d26a1b139 100644
--- a/drivers/i2c/busses/i2c-dwc-adv.c
+++ b/drivers/i2c/busses/i2c-dwc-adv.c
@@ -274,6 +274,12 @@ static const struct dwc_adv_i2c_match_data dwc_adv_i2c_min_match_data = {
 	.rx_fifo_depth = 2,
 };
 
+static const struct dwc_adv_i2c_match_data arm_agi_i2c_match_data = {
+	.tx_fifo_depth = 256,
+	.rx_fifo_depth = 256,
+	.clk_khz       = 250000,
+};
+
 static const struct dwc_adv_i2c_match_data tda54_i2c_match_data = {
 	.tx_fifo_depth = 32,
 	.rx_fifo_depth = 32,
@@ -1387,6 +1393,12 @@ static int dwc_adv_i2c_probe(struct platform_device *pdev)
 	return devm_i2c_add_adapter(device, &dev->adap);
 }
 
+static const struct acpi_device_id dwc_adv_i2c_acpi_match[] = {
+	{ "ARMH6990", .driver_data = (kernel_ulong_t)&arm_agi_i2c_match_data },
+	{ },
+};
+MODULE_DEVICE_TABLE(acpi, dwc_adv_i2c_acpi_match);
+
 static const struct of_device_id dwc_adv_i2c_of_match[] = {
 	{ .compatible = "ti,tda54-i2c", .data = &tda54_i2c_match_data },
 	{ .compatible = "snps,dwc-adv-i2c", .data = &dwc_adv_i2c_min_match_data },
@@ -1398,6 +1410,7 @@ static struct platform_driver dwc_adv_i2c_driver = {
 	.probe = dwc_adv_i2c_probe,
 	.driver = {
 		.name = "i2c-dwc-adv",
+		.acpi_match_table = dwc_adv_i2c_acpi_match,
 		.of_match_table = dwc_adv_i2c_of_match,
 		.pm = pm_ptr(&dwc_adv_i2c_pm_ops),
 	},

-- 
2.53.0

