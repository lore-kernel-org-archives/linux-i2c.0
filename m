Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236555;
	b=SsCz+bQ9StoQ+Gs9MbYfrSr2dHCPcq4TiVwuzAjPKPT9VmaJ7zKeOAZyO0bBD3o3SOGD
	 WYE4SnIULFk9FWTPS2ijr8pVR9GboER8uow8hnNNvdPmHmU30bagWXXsz+6FSS4OnzNY4
	 ffUoHTCWTgTp86UWHUaWU7xQ38sv4k9y0ZDWa7AF4g74pAdjec8yOv0GyJ/MDBQ1ECMku
	 7CNy8Nay5W05dj264x1bIFcR3MUavUKRuMlXykF7lGrbB0t8jRGyiIMzI6TJR8ogYjTEY
	 5bvliYZrLGNO8KksG1RnOvmLbE8kVEXzmhhpHh8H11Pv3S1qbSqmhBSgUZYoVq+H76w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236555;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c5wxmds0DAfVIlu01TnfTxEpCbTkWaN6QEtXZkdcfUA=;
	b=2fjX7LFOP6qTevoSPfBD59aBFp+ch8220Fw2RYatD0k1HXQGmMNNrhu3y2JN7/T+/YRX
	 uoxQWKBsQB8ktWbd9jeojZ3qdLzXeRsfoaxw72M11L10xgIe0gp2FuQj5nH3tsK4WD6jq
	 QaVat7okFrzGxOOpX6SI/27OS0V+Yfoq2AbRbyov4QOFlEOokKxX4JipJNGM4om1kuYEZ
	 Z2IM+fq9ylX7puiCNNi2SJdt6mvoJ/h2ALzPfqdqrgh3SGdMXQFbo8DNCiSTtmeb5QYaa
	 IlSbvD073YGkS0BgCSIIpt2801YHZbl0DspTz1IjqR8J2V4wsVeu2qgTqUhOcCZPR6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=jdlJV2TD;
	arc=none smtp.remote-ip=115.124.28.193
Received: from out28-193.mail.aliyun.com (out28-193.mail.aliyun.com [115.124.28.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD7E606A32F;
	Mon, 14 Dec 2026 08:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD7E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=jdlJV2TD
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236551; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=c5wxmds0DAfVIlu01TnfTxEpCbTkWaN6QEtXZkdcfUA=;
	b=jdlJV2TDSl7XZ4hBhyWPpjj/6IMPkKHPD0PyGV3dBeyWBK2HHM8skzgIOkt+s6JZE7wsH/UVVaafoviL9WKdmtB7pzaQRZmkuzFB6k4/joiHhLkm2xlf9OzCVjDg3KFjxW0H6xZXX9lpVCiAsQ5zS1sbUMxBFZ2sacbQo6pxuGI=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1266565|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0291547-0.00119731-0.969648;FP=16936738963101077847|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNVx5C8_1797236550;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNVx5C8_1797236550 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:30 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Shyam Sundar S K <shyam-sundar.s-k@amd.com>,
	Elie Morisse <syniurge@gmail.com>
Cc: linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] i2c: amd-mp2: verify the read length reported by the firmware
Date: Mon, 14 Dec 2026 16:22:29 +0800
Message-ID: <20261214082230.52654-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101650.1859783-1-zhugl3@xiaopeng.com>
References: <20261211101650.1859783-1-zhugl3@xiaopeng.com>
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

A correction to the note below the diffstat of this patch.  It says that
the change was verified by compiling an x86-64 allmodconfig kernel.
That build does not compile this driver, so the statement was wrong.

The change has now been compiled in an x86-64 allmodconfig build (zero
warnings).  The path it changes has still not been exercised at runtime,
as the note says: it requires the AMD PCIe MP2 I2C controller.
