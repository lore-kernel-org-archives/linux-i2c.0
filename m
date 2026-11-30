Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020663;
	b=jxkhOfMTOzdqLa8cMtvgnBjlIxqnlGYPrB3u0f3nvryh0hp2WX05HrmdKHjuZbrnEFNs
	 LzQMnmAfL6+N5gVNwZN66qwC0k04vtRIvUuQ7qmSG8hUAZexyeYd8nL8cqaJ2JN9604EJ
	 DcEjfUG0PJuyzNK3tKQneAswOEM+VrzKzvtIPSwQ9OB5LYCYGXMRbIUAvVOw816x6t/mo
	 4URAlAEOIc996+AhJRhzI/VOiE7GWPSMg4HGyuxJ/94yQCvsTadqzXMBwPdKCpWt2e80z
	 Xem5jdoiFOUhTNObPZrfDBrBhXD3sz6x/h2KWXJg8VDYYGA3ix9I3W3zRBUATZvX8vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020663;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=vxIaHCD1B+K2dRmqXwkeoFjGdbt8gPJrmonOWyAxJFM=;
	b=03WaN1UcubSiU71Ukm43wuVJIBsK3/bLi9/DZzEb4VTOVKipESJe52orijJpEO9n9fas
	 kwhpSarELH8MuTXemB//Tr5NtgaE7Awbi1ETdRKMfW8yAKeVX4e+tOioTKZ1Vo+0Ee+P4
	 fkC8P/yEEawWtf96aEbpqQIshzxj+sX3hmv2RslG02XwYIy4A5HRPOWaQ+xhXxHEOgaQb
	 MWcfIsJ/p4nHfASjTTWnYsingApdzhg3eqQtsxHm3DfdJ67ZcvbJ84tQn4PH2jIe2Mcx/
	 RwCXAJy4y2Hpptewj51hS1y4csUmjM3Hd/cYowuzFRhk+HoCXJCU/cFq6V5TYnNrpDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Tri5xO23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.51
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013051.outbound.protection.outlook.com [40.93.201.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D8F606A31C
	for <linux-i2c@vger.kernel.org>; Mon, 30 Nov 2026 06:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00D8F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Tri5xO23
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Abvi6Il61BXpPdzzS0yNkeLMuYr/yQN08ftE5VNHheLt0Vev8v6yqZ3SlNrU3XgDX53ZryPFZaAI59bAsKJgiZNZd+0e5/Gi+PgC1X2pvAy4rum3t2E2VPEHZOU3f7tL7cxOO+RHB3QqsgvzTPE5WvWAcCAugaUxGg37sjdORgJ6iIc4glt4pvjWVhK0Te+nJJdTwDKrpIYXU5C3pqLGUMP6eLN0drqdpNCZpMLMAQS32hlun5c4QoFeKb+AubyLCJCULyMEnCX14ZE7QpekqTIzHM/H+rvlHDYJQ8Wp/5xYMPDVOeMCySc+vEfIfUEC0zUtoNw2r88IY1iJFbNIGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vxIaHCD1B+K2dRmqXwkeoFjGdbt8gPJrmonOWyAxJFM=;
 b=SIZX6FigYMm9QTSPh67VyvgkzxsavSo/aoMWD1qhQAnIlKO6q79kNtzUKlX7qBlm2HHsqXzeAzmOUQOFd0d2+D8GLWED9f3fNaImolo3vhlWDpXZqIHgYuGH6gfqCj7RQN6ln29C1UtYvKAwR6YwkrcRIZCCRr63Nys5qGJ9MX4Nl9ZU/tAiUSmkcHu/IHV/AKGlkqBEtLYxWjJdbxlEDFvyjAwEs7CyEoalKfA5A8f4axNdX7g2aN6+uJyZxhaXwpSlbJVyQV4xDmujJHeX7/tAgTC7U3RNHlVEmGX/BB1THOR4zQ3vDRFCdfha91/Q8EkDlALWBShoAei/hdocxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vxIaHCD1B+K2dRmqXwkeoFjGdbt8gPJrmonOWyAxJFM=;
 b=Tri5xO23KYNGPYhVw9H5HvSa0WUeYNVLNVC+g7hfTGyZkF/h6dGmL7PiuTtn2n1jLys0wthhyReBTk0+Pd2b3GbPi3sTlBTXuHD5lOVblkQTY/AkQYzDeLgIfk4PxrhPJ9kvGgHSM5nh0roBCjBvuHrijZfWKaSD3T+MHOmW5OU=
Received: from SJ0PR05CA0098.namprd05.prod.outlook.com (2603:10b6:a03:334::13)
 by SJ1PR12MB6339.namprd12.prod.outlook.com (2603:10b6:a03:454::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:37:38 +0000
Received: from PH5PEPF00000030.namprd04.prod.outlook.com
 (2603:10b6:a03:334:cafe::5c) by SJ0PR05CA0098.outlook.office365.com
 (2603:10b6:a03:334::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.8 via Frontend Transport; Mon, 30
 Nov 2026 06:37:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH5PEPF00000030.mail.protection.outlook.com (10.167.243.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:37:38 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 00:37:36 -0600
Received: from xhdharinit40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 00:37:35 -0600
From: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
To: <linux-i2c@vger.kernel.org>
CC: <jdelvare@suse.de>, <git@amd.com>, Vasantha Likitha T
	<vasanthalikitha.tandra@amd.com>
Subject: [PATCH v3] i2c-tools: i2cdetect: Add options to set adapter timeout and retries
Date: Mon, 30 Nov 2026 12:07:23 +0530
Message-ID: <20261130063723.3894244-1-vasanthalikitha.tandra@amd.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF00000030:EE_|SJ1PR12MB6339:EE_
X-MS-Office365-Filtering-Correlation-Id: ed2d024b-f122-4a51-9b79-08df4eac6d2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	jG6ODIrw9v4GKkDvon6L9ZYH7OLUkK+PLZ5w7CHIGeFzUTsmpI6fVPujGNaSymciZFvkPii3Ca0SmvoDHLSbOKijgBa7Wdo3SArhothiuTc2gnyA2MfgLSdZm6xxrTqMnHY0oC4AYwwq/uq3cnZsRrhM+W084Bg+MoQSYVIFhz8kJJYo6pjMOKtIbmZg5oSOxMdYpJRphpRF95PHFb38Tt80tZUG/v2Tikl80dFI+o6mdxmnuOF1akqzjx4lV8edoZYIW81SOm7UYRKdhhvFdRhluWGf/CSYwk9lB9ghOT0cvcSCks1pk1xGKaqv3rSSmR02BFyr6lpiOj+3jiZsS5hLNSeDP+N8ob6hJJDL2wS2+q6IQ8i8AOljctBo5q4oER3wrhduwBoVGdg+PkNCFsZIxXan5+NJMsEmcEB0towAnpojexZaqLP/fNH9gWVTqxv8i7oaDdtKAO1k/p3/EjufEENMEYkyesWjhNWGvgQVVMJEc8JQV3x3Zu3FeimC6eXp8f0w4MPxBggZjvDXqwUM3TVXFr7757kg6WvqHV8U6Oyf8OJrWp1mK06B+XKQWx1PorvFKCwyf5QnyFN0T2hip3XEvLTK6cnwDnii3sBxe3tGe6ZaY8TJZBrINvukLhSRl6QheChtDImNHY/9lsIbBs1JgMkKFCrvktqYWrLK/aUQPI9Nwenrlj2jKjbC4Kpc7cIr+EuqlG9hW9n5rA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	WO8W81fxWs3aPE8VpseDQBmaG+1/469hiGJfth9zcKYCbHNpA5Si+7ND01rl4JZdtjxv1/1HfGNQqSrHB/18dCILQs906W/UdVcFbThJmd8Mdz+A3InYiVUS6mYfopK1JIcDptYFoIQcCT/L3k39dk+1mJNr9CMzQ285BHrg9IjcZBYO9RPGQQ+XQo5Eb16P8AlYbMH5uVpHoD5WoLT4P5C9WKVunw6pgFxku6qR8kBkTirjnfBfXESZeblhAhXwnJtsKVFXhcGSBBcusDu4zyF+MkKnGsB8n2oKQbkM8kgyj2jQQA9/2YZ25LiSQHcmMGGlSYeqULC/AEvpdZ+wcpctza3MU8+77y48KRM7UK83r+2fVjup70MqNwJGVsPAgyTVMhvvYVVCwyG6/TBG/Za/OdP/VYK/XR1e+vKHg/oyXIkTiEzkEUTmacRRhxuJ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:37:38.1881
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed2d024b-f122-4a51-9b79-08df4eac6d2e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF00000030.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6339

Add a -T TIMEOUT option that calls ioctl(I2C_TIMEOUT) and a -R RETRIES
option that calls ioctl(I2C_RETRIES) on the selected bus. The values are
set on the adapter and stay set after i2cdetect exits, so the options
only set the values and do not scan the bus. They cannot be combined
with the scan options or an address range. TIMEOUT is in units of 10 ms.

Signed-off-by: Vasantha Likitha T <vasanthalikitha.tandra@amd.com>
---
Changes in v3:
- Update -T and -R as a separate set-only mode, as suggested in review.

Changes in v2:
- Move the change from i2ctransfer to i2cdetect and added -T and -R
  options, as suggested in review.
---
 tools/i2cdetect.c | 62 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 59 insertions(+), 3 deletions(-)

diff --git a/tools/i2cdetect.c b/tools/i2cdetect.c
index 78a0955..b9a675a 100644
--- a/tools/i2cdetect.c
+++ b/tools/i2cdetect.c
@@ -37,9 +37,13 @@ static void help(void)
 	fprintf(stderr,
 		"Usage: i2cdetect [-y] [-a] [-q|-r] I2CBUS [FIRST LAST]\n"
 		"       i2cdetect -F I2CBUS\n"
+		"       i2cdetect -T TIMEOUT | -R RETRIES I2CBUS\n"
 		"       i2cdetect -l\n"
 		"  I2CBUS is an integer, I2C bus name, or I2C bus device path\n"
-		"  If provided, FIRST and LAST limit the probing range.\n");
+		"  If provided, FIRST and LAST limit the probing range.\n"
+		"  -T and -R only set the adapter value and do not scan the bus.\n"
+		"  TIMEOUT is in units of 10 ms. RETRIES is the retry count.\n"
+		"  The values stay set until they are changed again.\n");
 }
 
 static int scan_i2c_bus(int file, int mode, unsigned long funcs,
@@ -221,12 +225,14 @@ int main(int argc, char *argv[])
 	int first = 0x08, last = 0x77;
 	int opt;
 	int yes = 0, version = 0, list = 0;
+	long timeout = -1, retries = -1;
+	int scan_opt = 0;
 
 	/* handle (optional) flags first */
-	while ((opt = getopt(argc, argv, "FVahlqry")) != -1) {
+	while ((opt = getopt(argc, argv, "FR:T:Vahlqry")) != -1) {
 		switch (opt) {
 		case 'V': version = 1; break;
-		case 'y': yes = 1; break;
+		case 'y': yes = 1; scan_opt = 1; break;
 		case 'l': list = 1; break;
 		case 'F':
 			if (mode != MODE_AUTO && mode != MODE_FUNC) {
@@ -235,6 +241,24 @@ int main(int argc, char *argv[])
 				exit(1);
 			}
 			mode = MODE_FUNC;
+			scan_opt = 1;
+			break;
+		case 'R':
+			retries = strtol(optarg, &end, 0);
+			if (*end || !*optarg || retries < 0) {
+				fprintf(stderr, "Error: Invalid number of "
+					"retries!\n");
+				help();
+				exit(1);
+			}
+			break;
+		case 'T':
+			timeout = strtol(optarg, &end, 0);
+			if (*end || !*optarg || timeout < 0) {
+				fprintf(stderr, "Error: Invalid timeout!\n");
+				help();
+				exit(1);
+			}
 			break;
 		case 'r':
 			if (mode == MODE_QUICK) {
@@ -243,6 +267,7 @@ int main(int argc, char *argv[])
 				exit(1);
 			}
 			mode = MODE_READ;
+			scan_opt = 1;
 			break;
 		case 'q':
 			if (mode == MODE_READ) {
@@ -251,10 +276,12 @@ int main(int argc, char *argv[])
 				exit(1);
 			}
 			mode = MODE_QUICK;
+			scan_opt = 1;
 			break;
 		case 'a':
 			first = 0x00;
 			last = 0x7F;
+			scan_opt = 1;
 			break;
 		case 'h':
 		case '?':
@@ -279,6 +306,16 @@ int main(int argc, char *argv[])
 		exit(1);
 	}
 
+	/* -T and -R only set the adapter values, they cannot be combined
+	 * with the scan options or an address range */
+	if ((timeout >= 0 || retries >= 0) &&
+	    (scan_opt || argc != optind + 1)) {
+		fprintf(stderr, "Error: -T and -R cannot be combined with "
+			"scan options or an address range!\n");
+		help();
+		exit(1);
+	}
+
 	/* read address range if present */
 	if (argc == optind + 3 && mode != MODE_FUNC) {
 		int tmp;
@@ -322,6 +359,25 @@ int main(int argc, char *argv[])
 		exit(1);
 	}
 
+	if (timeout >= 0 && ioctl(file, I2C_TIMEOUT, timeout) < 0) {
+		fprintf(stderr, "Error: Could not set the adapter timeout: %s\n",
+			strerror(errno));
+		close(file);
+		exit(1);
+	}
+
+	if (retries >= 0 && ioctl(file, I2C_RETRIES, retries) < 0) {
+		fprintf(stderr, "Error: Could not set the adapter retry count: %s\n",
+			strerror(errno));
+		close(file);
+		exit(1);
+	}
+
+	if (timeout >= 0 || retries >= 0) {
+		close(file);
+		exit(0);
+	}
+
 	if (ioctl(file, I2C_FUNCS, &funcs) < 0) {
 		fprintf(stderr, "Error: Could not get the adapter "
 			"functionality matrix: %s\n", strerror(errno));
-- 
2.43.0

