Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.163.59.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295247;
	b=Jtsrq0QVy99HvpLeM6EJJa4z4y5MkTsBQi2JxslHOPEgi3V+JSO9GPjS/GXXPHPcu6IT
	 TVXAYEpMfbLi9+o4LHm0i/lyNINisr9+Rnh1ASQnMBzk5LwcvZzqaNchohfGUgIrCeNom
	 rUy8U/puuiLHaWCVbXwJq6pjDjfPaRUmf8pD5PPFgYTZ0723hArOoPQNtUZPaQosWdrdR
	 JqndUtGsrAHUvR2ij1uru85mYmDtMEd/1JvglAH0d9I9IzyddPIieMQ+UIAbWq908zPe9
	 YgZrqMqWF/LhMXNWmsiIrMbgib4UgM/qgJyRPH8M7krnqqWOtmFCfbfeTDKeY78o/9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295247;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailru-Src:X-7564579A:X-77F55803:X-7FA49CB5:X-C1DE0DAB:X-C8649E89:
	 X-D57D3AED:X-Mailru-Sender:X-Mras;
	bh=U0SGH7RbXCc3i+FJwPSDAk5Em8TAAiluRfhCcQnd3L8=;
	b=XQTf4MSUrkpsSgTjYrW55+JVm3noKnTP9XM28+H/rFlGhnEGw5NVkPSjUEuEjKAU0zyN
	 PYFy0YK2F8wIYd1gJ2rw6zxOWv5PYmrTpxDeU481b9QRl4urQlZmKk+sNlgDgNwoTYpm7
	 KLyQUpYugjemI6VHOQSiTdhFC3/Lswbe1+bhmIBZvAzjuCQKxUCtVwZrQHsm3nyw21ZDf
	 gOagFGv0B31b1S6tQNyV6jw/8PPXPvHv3RHqjNua4Ecz/ucX+FsFBS2A6sX2XZWZnQti3
	 cYZ/qI3mfPegkOOuYPm9KnnauQ/FP3W9qarBHUSA44BsfeoqTeXC6yF5sxZ1BpaiKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ru;
	spf=pass smtp.mailfrom=mail.ru;
	dkim=pass header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b="VAYd/EXP";
	arc=none smtp.remote-ip=95.163.59.36
Received: from send197.i.mail.ru (send197.i.mail.ru [95.163.59.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066AC606A31A
	for <linux-i2c@vger.kernel.org>; Sat, 26 Dec 2026 14:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mail.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mail.ru header.i=@mail.ru header.a=rsa-sha256 header.s=mail4 header.b=VAYd/EXP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail4; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
	To:From:From:Sender:Reply-To:To:Cc:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive:
	X-Cloud-Ids:Disposition-Notification-To;
	bh=U0SGH7RbXCc3i+FJwPSDAk5Em8TAAiluRfhCcQnd3L8=; t=1798295245; x=1798385245; 
	b=VAYd/EXPQFBWP0h7ed3BvCVMnmYpI1W7Z06P2SZXHcT+YtWSnsKLwq5kA2pdJnpIyKoaLD+v6iU
	51ovjGFKQFIrv5MbmKK04havEPWhxoAA/W+CB+PdTwdCta4SSsqyhbglvRe4h6ntOMEL5FwWImGSf
	v0Sd9rYEUV8XIV6d+um2ZF/T62uaTQneoR/hymqKR+aWAKtmnch4esAOWZt5dYe6WNgPskNFLduon
	Hv2O2JUc9JrabbKZ0pytkNNPbCDAdSAbqV9VJAur5xYuO0NVTBr/7w/dTUUVSGiiqhkFh9bcWi6Y3
	yVpaxzZWRp63h6ykUX26BuFyVW/E05JwdBAA==;
Received: by exim-smtp-6876cbb55f-4969q with esmtpa (envelope-from <misha.zavertkin@mail.ru>)
	id 1xhSjr-00000000HaK-3I4H; Sat, 26 Dec 2026 17:27:16 +0300
From: Michael Zavertkin <misha.zavertkin@mail.ru>
To: linux-i2c@vger.kernel.org
Cc: Chris Packham <chris.packham@alliedtelesis.co.nz>,
	Andi Shyti <andi.shyti@kernel.org>,
	Rustam Adilov <adilov@disroot.org>,
	Michael Zavertkin <misha.zavertkin@mail.ru>
Subject: [PATCH v2 0/4] i2c: rtl9300: fixes for RTL9607C
Date: Sat, 26 Dec 2026 21:27:04 +0700
Message-ID: <20261226142708.231086-1-misha.zavertkin@mail.ru>
X-Mailer: git-send-email 2.55.0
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
Authentication-Results: exim-smtp-6876cbb55f-4969q; auth=pass smtp.auth=misha.zavertkin@mail.ru smtp.mailfrom=misha.zavertkin@mail.ru
X-Mailru-Src: smtp
X-7564579A: 646B95376F6C166E
X-77F55803: 4F1203BC0FB41BD9770EFDC1F02A81D00AEA6C1D874D342F8B9BE50C853A3D1A182A05F538085040D77CB3FD830F50A83DE06ABAFEAF670566564C62ECCDE47BCABAE9467011B3E3F9A1BFFC5DE7340A
X-7FA49CB5: FF5795518A3D127A4AD6D5ED66289B5278DA827A17800CE78CB87876C5D626D4EA1F7E6F0F101C67BD4B6F7A4D31EC0BCC500DACC3FED6E28638F802B75D45FF8AA50765F7900637F88016AB904663428638F802B75D45FF914D58D5BE9E6BC1A93B80C6DEB9DEE97C6FB206A91F05B2C4A671CCC75EFBE72E070BE324C7D3C42F1CCCBBDE197A06BB0A4F435E46E6718B35066C979671628AA50765F79006374F09588CB15B21E6389733CBF5DBD5E9D5E8D9A59859A8B669875440691429F6CC7F00164DA146DA6F5DAA56C3B73B237318B6A418E8EAB8090A508E0FED6299176DF2183F8FC7C0F0EB20F09E7EDBCCCD04E86FAF290E2DB606B96278B59C421DD303D21008E29813377AFFFEAFD269A417C69337E82CC2E827F84554CEF50127C277FBC8AE2E8BA83251EDC214901ED5E8D9A59859A8B610E4EE32A3E37749089D37D7C0E48F6C5571747095F342E88FB05168BE4CE3AF
X-C1DE0DAB: 0D63561A33F958A5ABCECF6B5DC6B7B95002B1117B3ED6963D6607D1E5B71BA4C638DF663A625AFAC21EFC0AA0C58C2ABFBD89AD4F5B216C1E618B5D5F965AFDE992CA9783196CA2B2D1C9E48B6DC60AE2A7E19323554B12787CBDA4B9FA07AC65936A0BD82B957F4EAF44D9B582CE87C8A4C02DF684249C2E763F503762DF50F2237FE565727C05
X-C8649E89: 1C3962B70DF3F0AD73CAD6646DEDE1918E10F71CB4DF9F9677DD89D51EBB774225B6776AC983F447FC0B9F89525902EE6F57B2FD27647F25E66C117BDB76D659234F1A7FF12802C1ABEE388ED9BB50C90E3150E3BEBE8BB71C4730310B74D4792B8C26A516A09449B8341EE9D5BE9A0AC1EB7EE10D6AA467AB5B23AA652BFD3F041706ACA3D99DBA9350E1BD188BD56E4C41F94D744909CE2D653CA06E969CEAC4926F5095E487D6D64CFEF34022E96A964550E41902C4E4
X-D57D3AED: 3ZO7eAau8CL7WIMRKs4sN3D3tLDjz0dLbV79QFUyzQ2Ujvy7cMT6pYYqY16iZVKkSc3dCLJ7zSJH7+u4VD18S7Vl4ZUrpaVfd2+vE6kuoey4m4VkSEu53w8ahmwBjZKM/YPHZyZHvz5uv+WouB9+ObcCpyrx6l7KImUglyhkEat/+ysWwi0gdhEs0JGjl6ggRWTy1haxBpVdbIX1nthFXOcIETfglQORZ0zpDET4ZrlAo0bq3TDyw5v+G6YiroYwVaZziF+WTWo=
X-Mailru-Sender: FD65D7C492470CAEBA87A280A6668669D9B20F09A66BBE2C20C74B26AAFF9345D9D6F6E9759B99410C048345DD4C76B8F767ED260C4F5E398B67290C0B8F2C0D0ACA136676B1AD1C82BADC8C81B40964835B6B713A4867D9C77752E0C033A69E3453F38A29522196
X-Mras: Ok

The RTL9607C SoC doesn't support transfers with more than 4 bytes at
once. This series aims to respect controller max data length.

Tested on BananaPi BPi-RT2 - RTL9607C, EEPROM read and write works with
block access. Also tested on Xikestore SKS8300-8X - RTL9303, SFP modules
reads and works. Both tested under fresh OpenWrt snapshot.

AI was used only to split fixes in separate commits.

---
Changes in v2:
- Fix registers clobbering instead of removing block operations.
v1: https://lore.kernel.org/all/20261220133500.2803010-1-misha.zavertkin@mail.ru/
---

Michael Zavertkin (4):
  i2c: rtl9300: move algorithm and quirks into driver data
  i2c: rtl9300: set max_len for RTL9607C
  i2c: rtl9300: WARN on possible buffer overruns
  i2c: rtl9300: access only the data words that are used

 drivers/i2c/busses/i2c-rtl9300.c | 38 ++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 9 deletions(-)

-- 
2.55.0

