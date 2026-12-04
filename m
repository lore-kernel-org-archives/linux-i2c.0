Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402158;
	b=MAL2keDY+pRg8XwO5D66wdyNbgjBmugLvGiUdNSR8jB4BJumn8IyqoEii1QlU9HQ49lU
	 cKVOEpNvWKUMltxR6Lys9b4hgH9WGrHOy8+jsAGlLGpHI50Fx0w3LTTh2SvanqopNj03J
	 RmP5vQkB+26k4Xtz3QeKkxZ/bTuEuTB+/YKbt1FbGzivYD2fXNL7hM4F65DwO0+XSK8ZD
	 LBuhzomx810t8xpv+6jGXTOCPubtt6dZKMPpC87KBYezhvacI3IPt+O4lKUNHjnxLjeuZ
	 MAQ8bUMUP6o90hH/fbGz7kP2/qFT4Lz5OOs82YEIPvKGnmQ5AAFeRn7wZ2n8pIYgK6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=yTiM207+SiEI+4aKVHAnSWYFenoadB58+V1u2na00G8=;
	b=r/MQ9K8KMpJ8ARUH/U3tl2NB4g06/TvhXMZnmpx77TOU5/h9CfCiTi3yIuOA+bzE6Lsq
	 iw+ICNvgSqz3yA/wDiCId31XaXaqtd414fLvMTwI+phsIzbgvSgzpZpdi/y36Kgjg/4dG
	 F2BTrDkXbg3Ccb44uMvakaNiqZKYZ0tDC4NNx/3vsYR22A4eQ4WWkAG75cP3ZVrmWD287
	 uzmleaKnBhe/Mavd7mqOA9cY3pKbdMwN2Y+pG7cUXcQI2PgByD7Gc3WSfLBuA32evdnqA
	 cKeIlyxC8Pg2vLPtgXsfOk+EcUArlEr8/fBK93gpNCnmE9oVML3Q+/0Y5RFIeWFjMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gcPNUo/k";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BC5606A32F;
	Fri,  4 Dec 2026 16:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BC5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gcPNUo/k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796402158; x=1827938158;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=yTiM207+SiEI+4aKVHAnSWYFenoadB58+V1u2na00G8=;
  b=gcPNUo/kVwAWU79WU5z0/eHFMSI12WcK5bRjfmZg0qcHorJidcWcP5y2
   8C0P6vWJPykw3RblYcXop3EmzQCcK4dw4YFTCDFrHQSZ3ipCUpWcxpCpC
   i35cYvLDooEwHbfVr9oA+LCfkIUd4J5/L7z3wmKgpB8t0es6LzL2tuKu1
   Z/VzwkjSbfx4rFLPV29o2Y29FuKY7hfRllzTrP4eW/ubBU+rmOQa075XJ
   +3xNk8yeqKj54O9683AdUbmuYp/257owM4rfonYnDbxJfzM5Bh5BWeiKC
   cVqj5hB/nF2IqMfVVEpwhCZ81rVsY4orufhmq9cyF52meA59AoUYEX8hB
   g==;
X-CSE-ConnectionGUID: HQNHm2MrQfWST+zVt2AI0Q==
X-CSE-MsgGUID: yeafj4CsTIi05VQ2J14ajw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5466086"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5466086"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:35:57 -0800
X-CSE-ConnectionGUID: dolrMo8ZRcmuYGxVV1QX2g==
X-CSE-MsgGUID: N+DNLAY1T82tflE2qMeYNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="16087421"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:35:54 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 4 Dec 2026 18:35:51 +0200 (EET)
To: Benedikt Niedermayr <benedikt.niedermayr@siemens.com>
cc: andi.shyti@kernel.org, Hans de Goede <hansg@kernel.org>, 
    baocheng.su@siemens.com, tobias.schaffner@siemens.com, 
    LKML <linux-kernel@vger.kernel.org>, linux-i2c@vger.kernel.org, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v3 3/3] platform/x86/siemens: simatic-ipc: enable support
 for RW-548A
In-Reply-To: <20261116142351.1228943-4-benedikt.niedermayr@siemens.com>
Message-ID: <8ec61b93-6f11-7587-ee4d-740f4c0620ac@linux.intel.com>
References: <20261116142351.1228943-1-benedikt.niedermayr@siemens.com> <20261116142351.1228943-4-benedikt.niedermayr@siemens.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-987686318-1796402151=:1171"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-987686318-1796402151=:1171
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Mon, 16 Nov 2026, Benedikt Niedermayr wrote:

> This patch enables the platform detection of Siemens Simatic
> RW-548A IPCs.
>=20
> The nct6775 driver is used for hwmon support and needs to be loaded
> during platform detection.
>=20
> Signed-off-by: Benedikt Niedermayr <benedikt.niedermayr@siemens.com>

Acked-by: Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>

--=20
 i.

> ---
>  drivers/platform/x86/siemens/simatic-ipc.c         | 3 +++
>  include/linux/platform_data/x86/simatic-ipc-base.h | 2 ++
>  include/linux/platform_data/x86/simatic-ipc.h      | 1 +
>  3 files changed, 6 insertions(+)
>=20
> diff --git a/drivers/platform/x86/siemens/simatic-ipc.c b/drivers/platfor=
m/x86/siemens/simatic-ipc.c
> index 8f99032897dd..2efaf9ac2be5 100644
> --- a/drivers/platform/x86/siemens/simatic-ipc.c
> +++ b/drivers/platform/x86/siemens/simatic-ipc.c
> @@ -84,6 +84,9 @@ static struct {
>  =09{SIMATIC_IPC_IPCBX_59A,
>  =09=09SIMATIC_IPC_DEVICE_BX_59A, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DE=
VICE_BX_59A,
>  =09=09{ "i2c-nct6126", "nct6775", "adt7475", "emc1403", "w83627hf_wdt"  =
}},
> +=09{SIMATIC_IPC_IPCRW_548A,
> +=09=09SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVICE_NONE, SIMATIC_IPC_DEVI=
CE_NONE,
> +=09=09{ "nct6775" }},
>  };
> =20
>  static int register_platform_devices(u32 station_id)
> diff --git a/include/linux/platform_data/x86/simatic-ipc-base.h b/include=
/linux/platform_data/x86/simatic-ipc-base.h
> index 2d7f7120ba6b..214a13d42ef2 100644
> --- a/include/linux/platform_data/x86/simatic-ipc-base.h
> +++ b/include/linux/platform_data/x86/simatic-ipc-base.h
> @@ -23,6 +23,8 @@
>  #define SIMATIC_IPC_DEVICE_BX_21A 6
>  #define SIMATIC_IPC_DEVICE_BX_39A 7
>  #define SIMATIC_IPC_DEVICE_BX_59A 8
> +#define SIMATIC_IPC_DEVICE_RW_548A 9
> +
> =20
>  struct simatic_ipc_platform {
>  =09u8=09devmode;
> diff --git a/include/linux/platform_data/x86/simatic-ipc.h b/include/linu=
x/platform_data/x86/simatic-ipc.h
> index 8d8b3b919674..4cdcf865a7f1 100644
> --- a/include/linux/platform_data/x86/simatic-ipc.h
> +++ b/include/linux/platform_data/x86/simatic-ipc.h
> @@ -38,6 +38,7 @@ enum simatic_ipc_station_ids {
>  =09SIMATIC_IPC_IPCBX_21A =3D 0x00001101,
>  =09SIMATIC_IPC_IPCBX_56A =3D 0x00001201,
>  =09SIMATIC_IPC_IPCBX_59A =3D 0x00001202,
> +=09SIMATIC_IPC_IPCRW_548A =3D 0x00001402,
>  };
> =20
>  static inline u32 simatic_ipc_get_station_id(u8 *data, int max_len)
>=20
--8323328-987686318-1796402151=:1171--
