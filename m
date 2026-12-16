Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411927;
	b=o4n7oCazQ2KUm/Iuk3LnkGifRDTlJpGIK7Q35GqNhq+7VT4K796TvktdWXRnqXNja9Mz
	 c4c/fXoW9a4zDh9CY3Uuqqf/3FUm282PcHLtdtmM1ZcJosiAPAbZE9GPxm6i2lJnsP6qX
	 GtLVRY2F397ELV88WfwPNzOpvBg7erJF8PPsf5W+jTAxfLWXezkpj6UC9Vn38f2LJ6mRn
	 /QpteeiRppbUmGd9YSYl8TiIY59vArrBSta6LcUzLqoLQ3xKg6ITkbrfSrzGi2eaxKYsq
	 64bn/fPq6CbE2y6ZGtHfMUlnaFoi4fMnVWWyZS7pOSLWrMq0as4t4VJLyHkM7uEDxMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411927;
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
	bh=xJwa4lr+mGDbn1mlDJqxCmjRUbjnELKfHrGgLUY/XVg=;
	b=io7F1NiCwWt7iwY/7KIbcKLDAos83bxym5LrBXCmFlB0NLKFQu5yi/DI021BBGCpNzVN
	 Ds37geRumntFAVBoslGNhUh35mX89X6jdGdvK7asEAiE6Q7CAeAEGVYcPT0CrFvXus3Kx
	 uiCkN6xnC+batFou+PLTuXoHCGTBptUWlDjR+mnYL0Fia+ks502+RVqSKbuNuDCYBEct6
	 K3j1fuQ0KN1Kn8q2z5O6Ewu8HGBYk3xPG5fpz5cw/8AWnufg13Sr0mySr07LHk10qSFL+
	 34whPSvndubeU75mxpMoMll3wpsfpGcq2EsATdyFgPODlZ6cZDFYvowOraD9mfxtahg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=axiado.com;
	spf=pass smtp.mailfrom=axiado.com;
	dkim=pass header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=hQPSzEbx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.122
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021122.outbound.protection.outlook.com [52.101.52.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDAA606A326;
	Wed, 16 Dec 2026 09:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDAA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=axiado.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axiado.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=hQPSzEbx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTy9rdTDcSPx14fcTA9W/rJL8v0M6eU7802qr3vj0/LdYpBuyub8LLxd8N45fYljxUqIyM3exVa5y+XaIonGHKQPRxKEsSYHcnv93BAEEkumERNh27fbRsHsr6FJ2ZsFhvYYhbfryzJCBzlINU9TczuvNjJf2bRpgdJpyj6FLUG6Ak08tGk20XgEL+qjKAtRRTrwn0wknnQCq7y1Jxh4wVb16chAO48BcZvWlnEkwEZ+a2FVxRrrq5QUK+7c6TDZr6If+LJKvZ3mrwl88EFcTtFdHv40wbXUXavskEIIfLiJ2zaaPrX36PXeZUWkwhkWffudbz8WjMGB14Deg0//3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xJwa4lr+mGDbn1mlDJqxCmjRUbjnELKfHrGgLUY/XVg=;
 b=MVOVSYzwkBbsTha1Z2l444oNMqR+26oS+0S+IT37QQUFUpPXRmAhcV7hBZVHadwYy/CPvxXHcsXZfDHMBjLesebal0LrKqPpuUoe8UZmS0KtH/7CEcwEeB05pfbolai8AppW5GwwiW+8mt1gg8+FAeJ0ja1pIoRiC61qghkoXxBSQNWZQpm47dkCcSqr3IfKq0PJ8zErTlQ6c6LaY8ZvR6wAVEC+8cF7J45f0xFk8gT/f49uoJIkHJ/1WNuzxIIJ8kVz9ZNDeuXdd725Dg0XuVzVepUjJ9M16emRGeLwjD5QKCQnWbu6lRY9bmj9TNniyI8R1T4q9gZ/FR5NxWfpvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xJwa4lr+mGDbn1mlDJqxCmjRUbjnELKfHrGgLUY/XVg=;
 b=hQPSzEbxr5k5g3WYu/4sPhFgo7jxB9X3yoHgLad0n+mS8LHTxSnlh+Zsk02ieWaOUjuCtZyMAsHlfs8EPPWkkd3L6072F0NriO8mJzDFtRFTRFuiUyYJBvVzOTatf3i8jVqtBTc/XZJfg9b3jrjetrg9GORYvXgwO2/mfC6HQbez/P0AHuHNF+ErV4VdFsUsS1MOH7hsJnkpXFC6F/3yNXeC9G/1EoNcZVwyXx1hcmrAiUxygdYpbL1IOQiU0f2raec6WGST0bjycxKOkVuRRMaAXHyDtDnnq51DMTidUNBXkG0qqP3+/h6LXivtxTJxJ/QLiUTFM8j4gqT6Dd1/wA==
Received: from BLAPR03CA0135.namprd03.prod.outlook.com (2603:10b6:208:32e::20)
 by CH3PR18MB5533.namprd18.prod.outlook.com (2603:10b6:610:15f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 09:05:22 +0000
Received: from BL4PEPF000003F1.namprd04.prod.outlook.com
 (2603:10b6:208:32e:cafe::7f) by BLAPR03CA0135.outlook.office365.com
 (2603:10b6:208:32e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed,
 16 Dec 2026 09:05:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 BL4PEPF000003F1.mail.protection.outlook.com (10.167.249.5) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 09:05:21 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 4EE704186B52;
	Wed, 16 Dec 2026 01:05:21 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Subject: [PATCH v5 0/2] i2c: cadence: Add support for Axiado AX3000 and
 AX3005
Date: Wed, 16 Dec 2026 01:05:13 -0800
Message-Id: <20261216-axiado-ax3000-cadence-i2c-support-v5-0-1bee67d20069@axiado.com>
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
X-B4-Tracking: v=1; b=H4sIAElUImsC/43OwW7DIAwG4FepOI/JGAhJT32PagcCZuWwEEGLW
 lV599FWWjv1kpP1W/ZnX1mhHKmw7ebKMtVYYppa0B8b5g52+iYefcsMATsQQnB7jtanViQAcGc
 9Ta4NoePlNM8pH7mW5IQw4whGsebMmUI832/sv1o+xHJM+XI/WcWt+9A1qBV6FRz4YMhj8A5GM
 +4eO58u/bAbX/FJdqserthIF7z1oKWywb6R8oWUsIaUjVSEwrhAegD1Rqo/UiD0a0jVyL6ngbo
 ACEH+I5dl+QUrFGC0zAEAAA==
X-Change-ID: 20260111-axiado-ax3000-cadence-i2c-support-53ec117bb074
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3287; i=syang@axiado.com;
 h=from:subject:message-id; bh=jFUv+6Y+2JG7m9Os63UlRYAcBUfgb61GiX17gFXQdAw=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmylkIAWpWD7jKlRidPcAxeeXTfp+smnAYbxBwvPLNXif
 yLCEv+qo5SFQYyDQVZMkeWrzrf8k7na9zr3riyFmcPKBDKEgYtTACayjpfhr/Ai+7wdbAytgSZX
 u07FLWLSMuY87szcy/ZkaUEB8y2pGIb/3u5bjbKnSk6Yc3iG0SzGRSnGp1J3H7udwX5wPt/sSSt
 /MgEA
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F1:EE_|CH3PR18MB5533:EE_
X-MS-Office365-Filtering-Correlation-Id: 27e626bd-959b-49b9-aa93-08df5b53b70f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|34070700014|36860700016|1800799024|23010399003|7416014|376014|82310400026|18002099003|10067099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261009221227099003|6133799003|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	sZWGW267iqQ4p++En0EdrZ/0zD6rs4or+inXhAc22J0/7AM7cmPca7MyStHMYITajioUMyNYibbpUcJuU0ElFrNvSFEZ8ptXyyeEEvvuNMagTXy+WCZYlXxK85lNzvucJrYtibkV1xou2NAdnCONyoOnq/TX7rKrXuREmzjVkHPFOonMYbK3SlHnz+XU9Im2KxMmOvQ/54W54MDrodzQ5km3m3bPtfa9MEyhmtZhKk7RCmhT4R3nXJaVn7En5jJIDkPCg2yxXgj3NzdQbunkNKWEOwbuTEOkeDcRnCSOtHVA0QZt9yB8H3De410755081uRi7BZAbD7v4MYwDAf49I3z1Cd2eu85wb2ooBGuzntLDfT9SbhU1hBE8/KnOj6njiF5jWGoa6icLiTQNMquv7pV0WZdeuekmc3cTFUSV1Ulhr44c0tq/0kXDF9B6HAgmwjbQEfEYcYct8ffcaTRfhzChf0DNhWEmxMdgOsCn1oGbO4DQhCB9RoRSz7A3Lt1nU9tz+dzSvF7bATdIzHsU21kZKwhQPWakMM8EubuVqEf1w7DY9UZmJh50E2qhqFuVv/OJ06CukN21X5h7ZQZZplkyKhkjNpyGSKgyZ3YUm+FXHH2ivnxdRqK67PNRfSJaLYrOmfMdc+rySZyQ/7o4A==
X-Forefront-Antispam-Report:
	CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(34070700014)(36860700016)(1800799024)(23010399003)(7416014)(376014)(82310400026)(18002099003)(10067099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mLmj/9Qof7iXixbn6PnB8XqyyPQ15LKwqQD+cxSL7ywXDz+cwsHaEpwmu1PWDDPFomAirkmveCKO6keEBx6YjjGhkPZcR8+VMM2HtabSXQJ5SJr5ncvYUzOc5p/NazEQYnu9u4QfTiqGkTSvlDLsQZBRM3vO8dH6VDllBLyvaIohOoSySdb7IX/A7z+VXx2KXTwJyU06I5FeTUYn6ELTJDDB+Ka7OIcqh65UQgNJym2SmuMZg0WIhflFbY8NPvMEg8DevgxI/9UwXhMQaAeqQOX2Pir8PizFobmiK71mwc1CFbV7DxUWzVZoqrTp32ygbly5m+N0BuFpCIOTDY3Co2yGJj6f/5uJRzFx01akf32lU3G3hWmPBxyeBd8u7dhV6jOYXZg/2aU5hYZhDsdXvodVLtxchyfHEdpGLPWfXT2bchP/gFzk5v8omvZilPKY
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:05:21.9897
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27e626bd-959b-49b9-aa93-08df5b53b70f
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F1.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR18MB5533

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
Changes in v5:
- Patch 1: combined "axiado,ax3000-i2c" and "axiado,ax3005-i2c" into a
  single enum, as suggested by Rob.
- Patch 1: kept Conor's Acked-by; the binding accepts the same
  compatibles as v4, only restructured as Rob suggested.
- Link to v4: https://lore.kernel.org/r/20261208-axiado-ax3000-cadence-i2c-support-v4-0-88e9e6f020f3@axiado.com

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

 .../devicetree/bindings/i2c/cdns,i2c-r1p10.yaml    |  4 +++-
 drivers/i2c/busses/i2c-cadence.c                   | 24 ++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260111-axiado-ax3000-cadence-i2c-support-53ec117bb074

Best regards,
-- 
Swark Yang <syang@axiado.com>

