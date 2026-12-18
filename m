Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598525;
	b=zuAS7Bi6xYghf864me/JFayXZOAw70ThB1W752IStsa3HoCGJlYkOzgF5Yg+kpFLD/Ht
	 e2+wk/KEgYkH2Mge1zYwKeu1rtKObV8rkLBK/5vjxLrZQXeercIGTTQ2J4k5gXnpfehuG
	 NMJKTgX2Q2CQDGGlNicdea2DuVu/5iLonws9dexnPd/pqN0z0q9Yfp+8TOo1iBWo9cCvc
	 SjXf9wiZImiIjctoSKEEpi4SaAijsryNCwf7OmccGfhgHio1HBJzVHO99OGqoX/ErJ3Ly
	 7W7oqIlxNx61kOkHmnI2w5FHawTQAfIdVZhun3Kdjmm8juZbUEwE5NDZNsklHLjfoUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598525;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iLzNkgWrsGzMQ+kq3j7mzOAnIHkkQCoFNOy0FN9QiOw=;
	b=J2n0DaRJeudoc0wfuYiawaoASgW4EXoXhLbly4C7KVcw31fax4brBoI9eUjga/0nuybz
	 MjrVO/5raxrFYFVRn34fKoWLqnxbNo2jzrquTZ7SUDBj/OvksGWKbJaxYxmm8Qbs/SgUS
	 GBJhoCMP+6GUAcZ2fVvc+Gzw1N+RlShqLEPuDEkuZe7wMEl5sUGe23jMGHSkV8XUII1Ww
	 Y0pio5CgdYIuzUhkRpCqwiPd7zXts5oIxZ0YOQxwdFb11FgTYqf8DMmwQGu26qVrpJsrt
	 4HDb0ZCUOovc34oo4Anu/XDkvfxpAhGBHcTRlGXWll6BiSbSepzcBzYkBZnMDCh63Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dDbcXpVy;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sYppAwWM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E809606A68D;
	Fri, 18 Dec 2026 12:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E809606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dDbcXpVy;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=sYppAwWM
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBhIgd685692;
	Fri, 18 Dec 2026 06:55:09 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=iLzNkgWrsGzMQ+kq3j7mzOAnIHkkQCoFNOy0FN9Qi
	Ow=; b=dDbcXpVyNnvOPNhpZOJKxQEaIufMudU55szP7B3Qdu+7B7fQ5lJyxKG8H
	iDePIcg1u643A7ryxGLdcWKxhqtqzqaK/rfH1YJtVR725DP4msQjLvhYzTMlhqDD
	GnSJwWkSmXZeszlewf/mKyDo4v1FShrwf2f9lIih62nNx2kWw/LQZmot9lNmssR1
	Qq7GNamNv1/LImXzAHwOUBvMrKjVYglfjA/1Qr7Dllyhnz6t7DQ+tGwyZFXj2gsq
	89pVPP+iQ9Uz7M9+5bn9RxvIE4UMh8lt3lq7lFJ9W+mi9lpK6OggpgCl+i+WsrZQ
	Xq6JBpnsEqsuKcIxBbor3DULK9sew==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013020.outbound.protection.outlook.com [40.93.201.20])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmtrpjx0k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 06:55:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ulycdeJp6Y176QJa0yVppX8nOfbxwj9946rM02U1ZE6auNAxUXyVbyNZHVOf9TU16oCDn5Zf3lD2eP1OShf+L8huMo9PA84wOJGh50+FmBtATELZoWLuGlpXZ173KTpB1KmZFwC3JOvMOpyLCy2kV+l1W9H5/lWsJQxBlohuGQBOfmkoweAOHg8y3IIlmbcpvISgiDs9gTaQJOtTmNyFtz+ntQVrr/qSekywSuxfJwxhDJqvVTSxhMCizlt2KFhRoZnIz46xrmge3LZ0pOYQKsj+hCn+9YieKV4+vrXbKtMoynet05kobREsqfq40fl/R9+eEPbzu1R0pzU7OdXEmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iLzNkgWrsGzMQ+kq3j7mzOAnIHkkQCoFNOy0FN9QiOw=;
 b=ixjMb939SEX1obPTA6t1Fhu2Fi/KLImmL76O6do9Q4mEvAX1xi0vokG16GafzCfRqTr4UhQwAAxK3TXkkGy+r67GGhjR6pZBiOCNNyk5tIZkSa4r0hNHgaHwct5ssANdTIhLsOeQ8JxBFwgNwjJsMAMA+tX1uDLbn+gyaWJAHi7DvwA+Oj+cYnwaWqV8TkTwTgVJmzLZnB7fBi5dqLUJ6IsybwY2D5DGfEeT5cabjxmpuEMhreQXeWw5As2Cd+oB5jM9fFESIMBjCDjSa2LAZ4E2Na1nS+HCXsyUxxIMpgQks0KGBvegGJLTXF0m5pqBpUIuq17DqhELP36Tf0/Pwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=starfivetech.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iLzNkgWrsGzMQ+kq3j7mzOAnIHkkQCoFNOy0FN9QiOw=;
 b=sYppAwWMjsY4aG/vPxa5O7+JTRmV2i4ZnbGjAmOlHQ5n6LWp/L93l4+lS4LheNh4XY/f52chN69yE/ROgl9xkrZzz1rYouk3d2M1rilG9eQhcN+kdopYJf9nuLEOwbBTFIriJpVMhyjX1/qEehRYLFOVx8wtHir26RlKKOWcseY=
Received: from PH8P220CA0012.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:345::19)
 by CY8PR10MB6754.namprd10.prod.outlook.com (2603:10b6:930:95::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:55:06 +0000
Received: from CY8PEPF0000005B.namprd21.prod.outlook.com
 (2603:10b6:510:345:cafe::54) by PH8P220CA0012.outlook.office365.com
 (2603:10b6:510:345::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 12:55:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CY8PEPF0000005B.mail.protection.outlook.com (10.167.247.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Fri, 18 Dec 2026 12:55:04 +0000
Received: from DFLE20.ent.ti.com (10.64.6.57) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:20 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE20.ent.ti.com
 (10.64.6.57) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 06:54:20 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 06:54:20 -0600
Received: from psdkl-workstation0.dhcp.ti.com (psdkl-workstation0.dhcp.ti.com [10.24.51.24])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BICrwai3554166;
	Fri, 18 Dec 2026 06:54:16 -0600
From: Aniket Limaye <a-limaye@ti.com>
Date: Fri, 18 Dec 2026 18:22:47 +0530
Subject: [PATCH v6 4/5] i2c: dwc-adv: Read ACPI bus speed limits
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
Message-ID: <20261218-tda54-upstream-i2c-v6-4-3d9453e0ba9c@ti.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797598438; l=2890;
 i=a-limaye@ti.com; s=20261015; h=from:subject:message-id;
 bh=jSLM1wAqRfcT4EMI0nyUm0uUD14qLT4SXhQyxqIEikc=;
 b=DjX3t+qORgT7izNSeRV70xRu/VuwO9gizIsG68bEEaXODOLydFmqOqOqNRZhiXVmtvoV8pqDo
 olcy35pSl5iDxY5s48ugkOow98Cexu+q49a/60prLA8dxRy6zd/bp+B
X-Developer-Key: i=a-limaye@ti.com; a=ed25519;
 pk=n08rZiCmdy5/1c6+3QoI+fu2cHoQt9cw7543u1YgAyw=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PEPF0000005B:EE_|CY8PR10MB6754:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c7dcce3-c61f-477b-48d3-08df5d0622fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	a5kSSeXiIJPQbCvunmCIEPhAZzv2sI2PUc4ltDhcZaBszyWlGXHMafHA/i3WrGqBW5T0gqh0R2BPtczgeULSWCQUwcz1UVkVcprM7fSTxAijIoQQ/Jvrona7K3sw23iHtvn9yWcrofAolE0ldh2paTv/tANYm2ek/AbGR1+GCkND9E73uUo48Hwdqw+N+RH1f0QIV0DQQ+dR9jEAPtOKzGoy2ePUbmJl3ypfVfHJh4xGDLvkuA37K/nCpsBWuS1ISD4GSSgBB8Eqw5Axznlqn5qEhlC76fXtbVSrORLFO01atyQXxVFsdd/wGU8Kd9k4gH3yEPVVpNagc8HokPv6nuMtJCJN6pxuXH4PbEWRMqVl93GsLx2JBkb7GeiemN4zXVVH7uGdsBSp/Tg/2P4sBlGuZ4xK413NlG2kyGMz96i4CW6sfF/HmPpMP1PX626XN9fcu/jzUxLQGaCTI4xAnNd1B7WpjlCCVjKNKEHIq1ZpO6VnRgc1J0xYy4N7AtJ9n8rtcMr1xO+7fed7wBfxjpBVPXOUTDRyhwPuZeASp72L6ZCL5r25R9yHrS9/5jDDQ4W+t11U2JIS07IJfCOMkZI92BH7VPWGB9H2mcxNkKxXIR7LV23995GrVK/dN9NJLge+ukJvcTCDZiKKsnjPVQ==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nVL8NlCMwk+utstNW6e4uS8uqTaSnCJjpH2emm/ZCmdot5HZOX7fImT9vSjM93sgwMfHFBoKOAXnZfbXA+ILPTLtMTBDbUiem7yynPIkXeU7R47eTwlChpoR9+umw3rqFU5hIiPWSnpr/sqEuRFfm4qpvSwMV9hx/Bqn841eTZ1WRMqF1Dtm0G91dXYavpxdoqYBrR0bI4fd6f6NUaIhUcxwKyRVneU+g81xv5bBuEPOZLWGKIwp8ydiqhqq6vfYXPY9E5onRp+GHkn3qOyOa5MUTkjMcFfLST6VoW7CHv3BvC7auCHvGa38HQ3QGpENwepYHHD7zB4cQJ+sfkSL1r1YD9hyYzczmiU4ij2oKTrb2N6F5l/l9c47tbI7BT2IqhpXcemF3YGh/mC7qRf5MjeLkF0PIAXlFjaWyrZX7ZNHWbhnNzO66YLErgGfXGGk
X-Exchange-RoutingPolicyChecked:
	SEF1wxzNoCf2+O4JYWBwobExX16eNec58d1C8uYsm3/BtxoKYm05K19LKURXme69xwqunWzKh5YIWDeolOQTdKCFGIbgFTT2+cpKVS/QYquSC3PHfHy++EoLoNGwFMairTCjo4GnrAue8yic+4Fx4+xvEJ/ZVVEtdPlSBk+wd6qHuNZYdKdK+39bawrfoUa66kZYpcjV/pvL2aGLp27lqoLq4ML/eVIOlb1+D+Y6sVlCRIBNBO1c5RKKAM9MVVGxO0yOmGPiFKp47v8r0l6K6na+tVT0NiQkjL6QflHQm+wDyjnYj25ZRUYIKF1cybBDHEwQX4IT2TpsaIPTZoAQgA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:55:04.7258
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c7dcce3-c61f-477b-48d3-08df5d0622fe
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY8PEPF0000005B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6754
X-Authority-Analysis: v=2.4 cv=JNuuIMKb c=1 sm=1 tr=0 ts=6b252d2d cx=c_pps
 a=H6CWIJr9C+/oc5/J52O/6Q==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=Mdgml4q2IOEYNpLQmnsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXzlemQej5hepr
 eg1OdtvjPzysW6cONj9dKXJQOsRfLFiZ63fMK3JpNsMtY5fsW7iizPCvbOqq4zEii6c4Nf2xaNr
 0QVutYpEw8x1D8f0hMz30lFCmTfQqRk=
X-Proofpoint-ORIG-GUID: epbShFtQHWYDInbbuNYPfWrpKWCbzYGQ
X-Proofpoint-GUID: epbShFtQHWYDInbbuNYPfWrpKWCbzYGQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MSBTYWx0ZWRfXzB4ppE5MkSMQ
 FxY5HRsA7Q8qM/ByMiwWCRAqjBe263w0aBxuskKLWtGzOnrX1asZ7Y/Iw8HvplYUQFGFekqvJV+
 GNzqSV45T0w9ZThGRAHMuC6ZcGL1K+itSHJVl50vVWU7tRMlFtOgQgyYCioV/ZxS1ddJIs3xSmU
 I/V+VFoNp9Xv6KxCLGYjZC2agz7pLYt4Bw0CLVhtMdsUfQe/TO4Qj3oTX4cFjddBNubInud9hpB
 P/OaEL0sy4rs7b4/W9gYs9T+My3ae/y1RPiEbbUpOMXGdggEFy17qNZDMUufiuPMVa5m4Te336I
 UkHcQ0VzoUwDul64MjpENK9iuSCoST1ZwhrJif2+cWwbKkydcfYGuEu0Bopm9b96/u6hb7qdpia
 S19qtZPCEcJWdXopt5T+pA+TS7YyOmZDvCxbF9E7IgyaFr2pp/4UWXvPei12Cle2sBx49F9f8mX
 ync+EBVLvMgfEnmIp0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 adultscore=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180051

From: Mark Brown <broonie@kernel.org>

ACPI systems describe their maximum bus speed in I2cSerialBus resources,
the core provides i2c_acpi_find_bus_speed() which parses this.  Update
the driver's clock discovery to follow a similar flow to the driver for
older DesignWare IPs - if ACPI is present with other firmware
description take the minimum of the two, if only one is present use that
and otherwise default to 400kHz.

Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Aniket Limaye <a-limaye@ti.com>

---

Link to original: https://lore.kernel.org/all/20261210-i2c-agi-v1-2-619a45558b36@kernel.org/
---
 drivers/i2c/busses/i2c-dwc-adv.c | 52 ++++++++++++++++++++++++++++------------
 1 file changed, 37 insertions(+), 15 deletions(-)

diff --git a/drivers/i2c/busses/i2c-dwc-adv.c b/drivers/i2c/busses/i2c-dwc-adv.c
index b04a6bd75fa5..6ca9cca8ee81 100644
--- a/drivers/i2c/busses/i2c-dwc-adv.c
+++ b/drivers/i2c/busses/i2c-dwc-adv.c
@@ -1160,24 +1160,46 @@ static void dwc_adv_i2c_configure_controller(struct dwc_adv_i2c_dev *dev)
 	}
 }
 
-static int dwc_adv_i2c_parse_fw(struct dwc_adv_i2c_dev *dev)
+static u32 dwc_adv_i2c_round_bus_speed(u32 speed)
 {
-	struct device *device = dev->dev;
+	static const u32 speeds[] = {
+		I2C_MAX_HIGH_SPEED_MODE_FREQ,
+		I2C_MAX_FAST_MODE_PLUS_FREQ,
+		I2C_MAX_FAST_MODE_FREQ,
+		I2C_MAX_STANDARD_MODE_FREQ,
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(speeds); i++)
+		if (speeds[i] <= speed)
+			return speeds[i];
 
-	i2c_parse_fw_timings(device, &dev->timings, false);
-	if (!dev->timings.bus_freq_hz)
-		dev->timings.bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
+	return 0;
+}
 
-	switch (dev->timings.bus_freq_hz) {
-	case I2C_MAX_STANDARD_MODE_FREQ:
-	case I2C_MAX_FAST_MODE_FREQ:
-	case I2C_MAX_FAST_MODE_PLUS_FREQ:
-	case I2C_MAX_HIGH_SPEED_MODE_FREQ:
-		break;
-	default:
-		return dev_err_probe(device, -EINVAL, "invalid clock-frequency %u\n",
-				     dev->timings.bus_freq_hz);
-	}
+static int dwc_adv_i2c_parse_fw(struct dwc_adv_i2c_dev *dev)
+{
+	struct i2c_timings *t = &dev->timings;
+	struct device *device = dev->dev;
+	u32 acpi_limit, acpi_speed;
+
+	i2c_parse_fw_timings(device, t, false);
+	if (dwc_adv_i2c_round_bus_speed(t->bus_freq_hz) != t->bus_freq_hz)
+		return dev_err_probe(device, -EINVAL,
+				     "invalid clock-frequency %u\n", t->bus_freq_hz);
+
+	acpi_limit = i2c_acpi_find_bus_speed(device);
+	acpi_speed = dwc_adv_i2c_round_bus_speed(acpi_limit);
+	if (acpi_limit && !acpi_speed)
+		return dev_err_probe(device, -EINVAL,
+				     "unsupported ACPI bus speed %u\n", acpi_limit);
+
+	if (acpi_speed && t->bus_freq_hz)
+		t->bus_freq_hz = min(t->bus_freq_hz, acpi_speed);
+	else if (acpi_speed || t->bus_freq_hz)
+		t->bus_freq_hz = max(t->bus_freq_hz, acpi_speed);
+	else
+		t->bus_freq_hz = I2C_MAX_FAST_MODE_FREQ;
 
 	return 0;
 }

-- 
2.53.0

