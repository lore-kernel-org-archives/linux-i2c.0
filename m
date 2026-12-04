Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402177;
	b=BlTy8G48yJU/YWoaAPyPzsC5+GqTId+aXOPxPGZvCWxTm9Ef+3zUHRuxTtm/7GiZT9uq
	 nXSSuMMMWP92JKbQCUCCiKTFbLAyaarAdckWnINsj4xjh2RyYy8F2YUejkfFs02XzLOyv
	 dZzYPkszmC9RpcVBMF3g0IDqdTV37ZkM6rRR2cc3O0k7t64kOhVi/xq978nefGH7ENMnQ
	 a4Q8W11xR33Ku78VgVbvFGCcvvcyG0Yjm/Vvx/VJHjchatLPJBtCVE8kHnM7LRRlOHw9C
	 xB+T2iqRNBpjf4mtatntRUnDOvzTASWHxe8NISj6VzRXHzrSS82GOkrqqFs3IXuRKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=NmEn7mZ4hvEWHqj0O9/ljBnPGm/cTEhrk2APAZJjOYU=;
	b=ihA4lm2HUChhnZRgH2/yMZVE61KLDnLa6Cg7SHUHoNvxe+BWY6RYR8q8uWhtFA2Dlllg
	 wrGjcQGRBcSvuwBAahPcawc/yO5wJBq3Y4jk8ubVNoPcqjj6JoIoS/hywuMlLkL+apHez
	 P8EYL2VoI75MYiDIKFZ59Qh+Rrz3DJZMq/eVdP76RxwB2WS9GEHTuR69YBN733oa3pc3+
	 tsNSNcMJiTDTKAMccNG5EDKi28CFBMayIY76v8YWcYQbZXrsIcB91StdKp4siVUv1drdN
	 Y38Pyj+SpImP5aDBPbkjwYRxDkZDx4balComael7i2ha0OY8pxnoR+MaQoWYMpr+WVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELtLYBtV;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEFE606A32C;
	Fri,  4 Dec 2026 16:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEFE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELtLYBtV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402177; x=1827938177;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=NmEn7mZ4hvEWHqj0O9/ljBnPGm/cTEhrk2APAZJjOYU=;
  b=ELtLYBtVrhEB7883wByh0tArmiGioweCtvxLDB4pWp2YaO5IYvKG+xvT
   LdiXghPXdEuK7mf+fsgKsMN36FpDb+J7BGN6sD8/rDbScbacEkBOqK7Sm
   RTtBT+P/11p4j+63QfYW3iRFjhYMR7ppJAttsYV2vNE/XKi7ydXMAdtUs
   tMZ8UJpNuz6mrPDwgO565CKIfEbM/55yivrzhkjbKBZrj+zG9jrN4kHyN
   uMsgbjx/OvWFWp8A0DpTz6yqrcgCUgp5YuE+J8SCU48bMSeDnYlmIFxTP
   TfqQim0M0nMG/icSLWvOTGpuc1a8gA3Z3RpywtrGcBwYJcLmqLM56J+xM
   g==;
X-CSE-ConnectionGUID: 1cLpI3liTUWvinYL/ucyPA==
X-CSE-MsgGUID: qLwnATkHQ0SVm7/yZyy3Eg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5492288"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5492288"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:36:16 -0800
X-CSE-ConnectionGUID: i3O9w4+BSLWqU59xUqutFQ==
X-CSE-MsgGUID: XXEXORK4S52H8PQ/0zDYDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13985118"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:36:13 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 4 Dec 2026 18:36:10 +0200 (EET)
To: Benedikt Niedermayr <benedikt.niedermayr@siemens.com>
cc: andi.shyti@kernel.org, Hans de Goede <hansg@kernel.org>, 
    baocheng.su@siemens.com, tobias.schaffner@siemens.com, 
    LKML <linux-kernel@vger.kernel.org>, linux-i2c@vger.kernel.org, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v3 2/3] platform/x86/siemens: simatic-ipc: add fan
 monitoring support for BX-59A
In-Reply-To: <20261116142351.1228943-3-benedikt.niedermayr@siemens.com>
Message-ID: <66037d75-4f83-95fb-af9f-aa10b00398c2@linux.intel.com>
References: <20261116142351.1228943-1-benedikt.niedermayr@siemens.com> <20261116142351.1228943-3-benedikt.niedermayr@siemens.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-264666775-1796402170=:1171"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-264666775-1796402170=:1171
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 16 Nov 2026, Benedikt Niedermayr wrote:

> Some fans on the BX59-A are connected to the ADT7475 fan controller
> which is connected to the NCT6126D Super I/O chip's SMBus interface
> (supported by the i2c-nct6126 driver).
>=20
> Other fans on the BX59-A are connected to the NCT6126Ds hwmon interface
> which is controlled by the nct6775 driver.
>=20
> This patch enables the required drivers.
>=20
> Signed-off-by: Benedikt Niedermayr <benedikt.niedermayr@siemens.com>
> ---
>  drivers/platform/x86/siemens/simatic-ipc.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/platform/x86/siemens/simatic-ipc.c b/drivers/platfor=
m/x86/siemens/simatic-ipc.c
> index 4a4509fc9263..8f99032897dd 100644
> --- a/drivers/platform/x86/siemens/simatic-ipc.c
> +++ b/drivers/platform/x86/siemens/simatic-ipc.c
> @@ -33,7 +33,7 @@ static const struct dmi_system_id simatic_ipc_whitelist=
[] =3D {
> =20
>  static struct simatic_ipc_platform platform_data;
> =20
> -#define SIMATIC_IPC_MAX_EXTRA_MODULES 2
> +#define SIMATIC_IPC_MAX_EXTRA_MODULES 5
> =20
>  static struct {
>  =09u32 station_id;
> @@ -53,10 +53,10 @@ static struct {
>  =09=09{ "emc1403", NULL }},
>  =09{SIMATIC_IPC_IPC227G,
>  =09=09SIMATIC_IPC_DEVICE_227G, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVI=
CE_227G,
> -=09=09{ "nct6775", "w83627hf_wdt" }},
> +=09=09{ "nct6775", "w83627hf_wdt", NULL }},
>  =09{SIMATIC_IPC_IPC277G,
>  =09=09SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVI=
CE_227G,
> -=09=09{ "nct6775", "w83627hf_wdt" }},
> +=09=09{ "nct6775", "w83627hf_wdt", NULL }},
>  =09{SIMATIC_IPC_IPC277E,
>  =09=09SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVICE_227E, SIMATIC_IPC_DEVI=
CE_227E,
>  =09=09{ "emc1403", NULL }},
> @@ -71,19 +71,19 @@ static struct {
>  =09=09{ "emc1403", NULL }},
>  =09{SIMATIC_IPC_IPCBX_39A,
>  =09=09SIMATIC_IPC_DEVICE_227G, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVI=
CE_BX_39A,
> -=09=09{ "nct6775", "w83627hf_wdt" }},
> +=09=09{ "nct6775", "w83627hf_wdt", NULL }},
>  =09{SIMATIC_IPC_IPCPX_39A,
>  =09=09SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVI=
CE_BX_39A,
> -=09=09{ "nct6775", "w83627hf_wdt" }},
> +=09=09{ "nct6775", "w83627hf_wdt", NULL }},
>  =09{SIMATIC_IPC_IPCBX_21A,
>  =09=09SIMATIC_IPC_DEVICE_BX_21A, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DE=
VICE_BX_21A,
>  =09=09{ "emc1403", NULL }},
>  =09{SIMATIC_IPC_IPCBX_56A,
>  =09=09SIMATIC_IPC_DEVICE_BX_59A, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DE=
VICE_BX_59A,
> -=09=09{ "emc1403", "w83627hf_wdt" }},
> +=09=09{ "emc1403", "w83627hf_wdt", NULL }},
>  =09{SIMATIC_IPC_IPCBX_59A,
>  =09=09SIMATIC_IPC_DEVICE_BX_59A, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DE=
VICE_BX_59A,
> -=09=09{ "emc1403", "w83627hf_wdt" }},
> +=09=09{ "i2c-nct6126", "nct6775", "adt7475", "emc1403", "w83627hf_wdt"  =
}},
>  };
> =20
>  static int register_platform_devices(u32 station_id)
>=20

Acked-by: Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>

--=20
 i.

--8323328-264666775-1796402170=:1171--
