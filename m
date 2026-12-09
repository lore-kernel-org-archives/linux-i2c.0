Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795886;
	b=wmrvf4CxjCrEWMFFU178l0BA0QWVqbcjxsm2PTPGuMwqdGEtr9qs5v8sKxnxRr9bPIpO
	 EO7WGdPTs2FmGPjMjwyxbwmYtmxXIeX/2i2MeNLX2xtTjMVvC9IXyDRg3fkGIhsE7w+Lq
	 11kx0b27ifOwYXwiy/8gCfLaracesDgGkWSgwwMpQiZdOA8PJcjJkdSKU/IyG6flyS8Uu
	 JnbFSGNLwv/laq9kmFki61WDpMlEft7oA/cTJEHat54lijYClIeyhVuPr6cYUAuyHpbBs
	 zK7OwA0t1BDLLO+GAjkbktI7btaZ4RxVv9MczuXFjWVCOrxHKUV4OJijftdiC0Ot6AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795886;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uJiweTts48HeLJf2x0NMPjNbeApvju/UPrBo+HSewFI=;
	b=UVE4FT96Mui5Mf+qRVZbzxtXm8UeBxuVuBe4GIvyIMecpx7qVj4iqfhsruxli2vN/y6j
	 q3bqzTBvHT/v4wN6sCuD1uXZndV4Y0pruMSaGvHvBdLGhRuhRlK/hbiG8f4jgJzcDLfmN
	 cCsyKpOs67Sontqct/vYyTFjni9yo9n8R93TqUQd24O+/zBsQwQX2zdYiQPQSDQaqZkSX
	 bUtfpDVmafmp7mW3FvH3jr47DolKMKhvSltfc5dOtfmthmLreQrxC3xmbpuG+EgpyR2oC
	 M6PoRrJA2dWAvkMC3yT7p4pLpI54zLFJJnZwfCC+4WZfuEgZX0hEbgKFaoa0gI6y4tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=a0JZxF7U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.108
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11020108.outbound.protection.outlook.com [52.101.61.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A7F606A31D;
	Wed,  9 Dec 2026 05:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=a0JZxF7U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hzEQG8n3HiqjmSW0Q/tk6SBrgAZHTSy4Nkeg/iI5Vq9HSsD7Kxj4e1Bl43/TIsPpLGwlX3zlpnp6M7gLAiZGN8n3yabxoRB1IVKGAzShuER9+qTM78b4LqJ4u2WP9q/FFv3BVeKdKzDkOnF5rJhE6vp/GwESZbgLAATRGbQvunUqPO9sR23yP66XKob+c1VrpFXzbe2SrIOTYRIFI5SaN8h/MFQA1kdwaxi54lOlgkKRqkr3ZCiIp4WggTr6/YSrClVTK4toot80S2lcaFKKXojX7zor9pJNimZGBT2fI+5CBqZHMGs0/aJq1pzlbliSQ5DQBzmJwqDgjElQIJ+a8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uJiweTts48HeLJf2x0NMPjNbeApvju/UPrBo+HSewFI=;
 b=dua65ZazxyWT6EVN3roCXSQflZNpnAAGXYctpfIXBuEhXRzN9+DMoOSrV2IuecSBA7fthduGkuxWCiHqWWUc/yHjOUdBwGaTqutBaxKe6tv2vrp3mfsvhntYVeMkMxsDWSorN+7SU4DEjFwI1Qzv3Dwcr02cNQNsVUUPePn4KU5CNGYHTB9IyBFdVgmWJmsn6eZsVrQjm7xuK22yAblFVEGlPNNU57a6qqb717I5vAajz9pMKPPidqOY12x48MYw2RBUntXWSXMhqx1TE5SIeyZJsVMhlvQ/5WnnA8bmGBtjfCbAXOTgfshA/X15nbVcTBbJ0FR30RezxJzNQB0lIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uJiweTts48HeLJf2x0NMPjNbeApvju/UPrBo+HSewFI=;
 b=a0JZxF7Uaedv7blpy1qGeZtjSxc07cFhtSMnfLbG4AevYOcf9EtnHP+Ai8ISPk3ERbjBuVpLjvhTZg9MIly/XnxBgml3pXoVaLEtYzB3feEqQRWcSqHBi+iNQdSfvzgTyGyUs2oWrGvmshlFcJ0PYabKSnkag1RJto6TYnZBr1PyyY/xY2RF7XTbS+zWl0gLajsoz/PXSm0rWnMaNH+OJJWDFwAyMFmBVMcjmDxZRCVAvC203vbK8McdQAba+pHAcYZ/lK8s3kaiswlyfDFm+sJAgGqbNcsTbeFEILI8FPMxZC00ZYJmmJjBzIZiiTyLQXKmdyTEFNh2pGUSgh20cQ==
Received: from MN0P223CA0024.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:52b::31)
 by LV0PR18MB988442.namprd18.prod.outlook.com (2603:10b6:408:398::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:58:00 +0000
Received: from BN2PEPF0000A990.namprd04.prod.outlook.com
 (2603:10b6:208:52b:cafe::4e) by MN0P223CA0024.outlook.office365.com
 (2603:10b6:208:52b::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 05:58:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BN2PEPF0000A990.mail.protection.outlook.com (10.167.248.137) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 05:58:00 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id A98224186B53;
	Tue,  8 Dec 2026 21:57:59 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Subject: [PATCH v4 0/2] i2c: cadence: Add support for Axiado AX3000 and
 AX3005
Date: Tue, 08 Dec 2026 21:57:56 -0800
Message-Id: <20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com>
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
X-B4-Tracking: v=1; b=H4sIAOTtGGsC/43OOw7CMAwG4KugzAQ5jxLBxD0QQ+o4kIGmSkoEQ
 r07aRkAsXSyfsv+7CfLlAJltl89WaIScohdDXq9Ynix3Zl4cDUzCXILQghu78G6WIsCAI7WUYd
 1SCLPt76PaeCNIhTCtC0YzarTJ/LhPt84nmq+hDzE9JhPFjF133oDeoFeBAe+M+SkdwitaQ/vn
 Q3GK5v4Ij/kdtHDRVYSvbMOGqWtt3+k+iIVLCFVJTVJYdBTswP9Q47j+ALJ4bRXeQEAAA==
X-Change-ID: 20260111-axiado-ax3000-cadence-i2c-support-53ec117bb074
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2909; i=syang@axiado.com;
 h=from:subject:message-id; bh=gKX7D90C4+VcS3p8e6hCcJL5ygVDShIEcNoQIfRu6no=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmyJt88VQxyPrzm81uFubqx9dTdT2yI2Jo8Je9TePue/t
 a7RdtWTjlIWBjEOBlkxRZavOt/yT+Zq3+vcu7IUZg4rE8gQBi5OAZjIsSkM/3SKrna/fv/2gNKj
 NO/d57pavjzWyEtrFq1WFfOQPMvNLsvwV/DsxPAQhY18jz7FsMcXxzKLz+Ne8uN+/0mOK6FbGeV
 +cAMA
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A990:EE_|LV0PR18MB988442:EE_
X-MS-Office365-Filtering-Correlation-Id: 42e0aee0-9947-45be-a2d3-08df55b961be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261009221227099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	QV0l2E7HCRVqxLo+i8V5p2xmfgQ8X6PpTDjUk8V1/YpcoQTpzPgC+FuFk4meohxFte5VlQTHTuH0TheO4mYvSPPEiUgBtIN85FoV4DJZvcChpFKH+LOYMq8Ue0ihrrGvMq8WQxrGpHj86N3lggZp2qv823pL+HjxeixfD5Kc4CvTPxbNZ1GJDJwBFrVuU287WE3aqTS+20/1aQyI6aZkWUnQKO515plRBIeWD72ypNIxGh0Lhb1QLzBC9m+RBvU4zDoSyN7tExeIo99UFxcwkiR5pACScP0bcXQ51+Q4HEmqDjdnsSiDis3BB9r4gC3+XfwSVdsjJYyMNoBw/Zo2fN003xZGWqfxJU3V2phNjUtqeMJhNmBgWdUFic9l+13yfsC9Qb7jkSsOq6eH3F2DDpYzZh/R8gV6Dk0UvkDYydmvvPB8PxsIOH60Mdmyl0eHh1PofsxOlbCEbrwhdVdBTm1/5qUSxiZrdALj8zGtiwra2TzuOQdfecXQ3Lf/fFAft6kZOZzSa+8uunz0a2riWUK1u8K3PsHNScwB0d3V8DRVBxJmuhNxKGMMvjEZ0GJBilKA9lOYFN2Ee+EJAPcxPuUpPrzCNFpMc37x6oY45oxFoMmF9uk43+h7itpFZVcY8TP1XbS+dEwUpjjdudozWO7F9S6vfW2f+lm8hZamJwk=
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261009221227099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	e5REPz54ab1WxNimjOS3pcUQY55UgC/Wj4R1Qck8TH986pukEOIPtkEtOFahxzrUxYwHJoQiNQl/pEoOnWJmYddyn3VaFZCFFBc1Dg79VzYzrCeiA721WsQb6wJJuUVMzabEFieYBK2PMHJk+uWUpU2XAIeG6nRADDYRZGd6TCmh0FUWUzw/LRL7ajt0byh9Rp8XuLYw86r1CXjX+LXekvbTAwBUt81Z8H00PLHy8gqBqSlNCYUG1BsZLpn7WKxS1R2ESi97+r6iIErTYxUn2WuowWuxI8VCHwVlZzmz5vv9RsNV4jcgI8Cjzgs0CG/CwTa2W93geoeuZ3P9zUgBp1HZPgqej8Q0ACZ1yn+YB1XNsBi6Yte175tV6FXe0GNkPc3OYTT40vQs/110o7G269IadnePK0kAGGI6rIeu/ZIjbTquUNs+5M3g5WgFNOin
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:58:00.5353
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 42e0aee0-9947-45be-a2d3-08df55b961be
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A990.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR18MB988442

This series enables SMBus Quick Write on the Cadence I2C controllers
in the Axiado AX3000 and AX3005 SoCs.

Both SoCs use the Cadence I2C IP (r1p14). The i2c-cadence driver masks
SMBus Quick out of I2C_FUNC_SMBUS_EMUL; these controllers handle Quick
write, so enable it through driver match data for the Axiado compatible
strings. This lets tools such as i2cdetect scan the bus with quick
write commands. The adapter also gets I2C_AQ_NO_ZERO_LEN_READ, so the
core rejects the zero-length read used to emulate a Quick read.

Patch 1 adds the "axiado,ax3000-i2c" compatible with "cdns,i2c-r1p14"
as its fallback. The "axiado,ax3005-i2c" binding is already upstream
(commit edf133cdeeb3).
Patch 2 enables SMBus Quick Write for both compatibles.

These patches are expected to go via the I2C subsystem tree.

Signed-off-by: Swark Yang <syang@axiado.com>
---
Changes in v4:
- Rebased on i2c/i2c-next; resolved the binding conflict with commit
  edf133cdeeb3, which added "axiado,ax3005-i2c".
- Patch 2: also match "axiado,ax3005-i2c" with the same quirk data, and
  reword the commit message as suggested by Michal (no "this patch").
- Dropped Michal's Acked-by from patch 2 because v4 also enables SMBus
  Quick Write on AX3005.
- Patch 1: kept Conor's Acked-by; the change is the same, only the
  context changed after the rebase.
- Link to v3: https://lore.kernel.org/r/20260630-axiado-ax3000-cadence-i2c-support-v3-0-4e217cfe5904@axiado.com

Changes in v3:
- Addressed Sashiko AI bot report: Populated adapter quirks with I2C_AQ_NO_ZERO_LEN_READ to safely reject 0-length reads and prevent potential bus hangs.
- Note on AI review: The bot also reported a pre-existing UAF vulnerability triggered by 0-length reads. Since this v3 patch prevents the core from passing 0-length reads to the driver, this specific trigger path is mitigated for AX3000. Atomic transfer issues are left out of scope for this hardware enablement series.
- Renamed the quirk macro to CDNS_I2C_ENABLE_SMBUS_QUICK for consistency.
- Link to v2: https://lore.kernel.org/r/20260611-axiado-ax3000-cadence-i2c-support-v2-0-cfdad0534afa@axiado.com

Changes in v2:
- Collected Conor Dooley's Acked-by for Patch 1.
- No functional code changes (sent primarily as a RESEND to update status).
- Link to v1: https://lore.kernel.org/r/20260504-axiado-ax3000-cadence-i2c-support-v1-0-97ed2fdc0b7b@axiado.com

---
Swark Yang (2):
      dt-bindings: i2c: cadence: Add Axiado AX3000
      i2c: cadence: Add support for Axiado AX3000 and AX3005

 .../devicetree/bindings/i2c/cdns,i2c-r1p10.yaml    |  3 +++
 drivers/i2c/busses/i2c-cadence.c                   | 24 ++++++++++++++++++++++
 2 files changed, 27 insertions(+)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260111-axiado-ax3000-cadence-i2c-support-53ec117bb074

Best regards,
-- 
Swark Yang <syang@axiado.com>

