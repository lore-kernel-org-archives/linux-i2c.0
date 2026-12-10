Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941904;
	b=SgIoY/bR08Bum6lw4ffgEquadFyRGbRY85HKkMZghDkvXIwtFUIe09jBHlPpqRl7H+I+
	 mGkVMkgBgW05KnHYIAFDsZ1ifYNkFZZx/jheykNh0SeT2K9hpo1iVLbzvBneUVNv3sLpe
	 diO3yJs6cgkFPMXvWEWX5JbTs5pqW2v3dfTUSDLAAhxPzSRaf/MCnZis+YheWh7RCbnxM
	 +30nM+iHy3r6WrgjfwxkEKfQdf3EQX/HXCAif03T+qTRi5uvINA35cC8Lgw/3atRuKV4j
	 GqMvb2eNnTJTG+GAgaIKYWQVlqNXpbSCYyJFgyzrMGhtF2ZRi8JN2gS+VyirJwcm1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941904;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y9SZmDD/Vq9JB4L5FqKou7CG5l0V1Sg4H/cDOnXngJ8=;
	b=AVZ7KiXwH4cgluWjzbbCQtbPSCwMJycMY99ztmmHWTj+t6xcDGqHbW6jCpf5kM020bGp
	 LQnKiYK1er187i0K3dCJ4zakyGBhZ2OitgwL6/KlLpBT5PjnN4hkzc7IRsUOQD1WHTPjz
	 QxUErhftlKBwoCOdFQATnHduYFQWsdbf2a6zRsYqnN0dshzds+kO6xsgfkbeMhUGKmZUu
	 XA3QaEvaye3shfsH9ieiHGUOiKNFkiVndSY+l9m/i5wVbJva3zvpybcm/6/5rYBVqB6b4
	 t529amx6pS3JqL/ND/gdIaEXjuKI2+uE7AC4SQbxEuNkSlF5w4WF+70jWokiYBvKOcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=aw+cIJKS;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69354606A31A
	for <linux-i2c@vger.kernel.org>; Thu, 10 Dec 2026 22:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69354606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=aw+cIJKS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=y9SZ
	mDD/Vq9JB4L5FqKou7CG5l0V1Sg4H/cDOnXngJ8=; b=aw+cIJKSnM01aajWK5Vf
	b2usJEAL6J87zcBatbwRFgkH+7pykDiDshs92yZzJ7LlIF2oQ0dOYIL0OWb/sY/I
	wI9HhVR7ElOqAeak/JNspLyK7t48qhD5tliTsCXm4aL/njWnJ9UZLnZZzoIo8CRN
	W65EAySmp/BXv6L6ymgbsHFJDiknK6+Eg6Y4kF4LKz4QHUJ+44x9PwS6bOVKy5vc
	Z1lJvsumWNFbLR+m6xOzNy1AtFsnpye0nDnzKDkz6TUNbg4YXfc51ZkS8n3gPi8o
	elTu8sR1aybCFzKv6gcIQlNHf/N0/s/ST+EeKalZ/V/D1k348BfpXs4IDhAk5fza
	fg==
Received: (qmail 937947 invoked from network); 10 Dec 2026 23:31:41 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:31:41 +0100
X-UD-Smtp-Session: l3s3148p1@A9OsI09iFtUujnuq
Date: Thu, 10 Dec 2026 23:31:40 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2] i2c: add subsys_i2c_driver() macro
Message-ID: <axsoTGWMI7uXJoLC@shikoro>
References: <20261202-add-i2c-subsys-mfd-v2-1-56f2cb2ac752@nxp.com>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="sS2FZy5h4YNQiQJ+"
Content-Disposition: inline
In-Reply-To: <20261202-add-i2c-subsys-mfd-v2-1-56f2cb2ac752@nxp.com>

--sS2FZy5h4YNQiQJ+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 02, 2026 at 05:43:21PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
>=20
> Add subsys_i2c_driver() so that I2C drivers registered at the
> subsys_initcall() level can avoid the open-coded init/exit boilerplate.
> It replaces subsys_initcall() plus module_exit() and is a parallel of
> module_i2c_driver() with the init call promoted to subsys_initcall() when
> built in.
>=20
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Replaced the old version with this one in my for-andi branch, thanks!


--sS2FZy5h4YNQiQJ+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsbKEwACgkQFA3kzBSg
Kbbs2RAAtPfO5Cyx8JiFJNoOLoWpRh5iPDx05uu2ZRRM91gqJuXAnnOzTSAuk3jG
Yip3y5DAwzIbT5KV1RLs1fkNco3L5GJfnVLXHdZhKzvdDmujb8udGkt0yCvXjspI
IbBW7KvJ35RhfY44GB9UoVinBwXDzCJE8pLJufNT6/Tqh3jLaORElWflt3EahKRK
RQ9IGPVse/hQtzXR6QLoJLOSwjIrckIyCqjNAYnCf8sIUN3VhV+0scnpJg6+nGPR
oP5Nhi9Y77OcHpmsigjygbIiLkNuapC0kv/6nnFlokJ5T0jH3/gUleLRPSMHd9rg
gQjWYHdvDJ8sB/Zzb8cpw48uGX+A/nk4w6q+4QD8rDZw3hG7VulZ6Cc7TT3iwe6k
ORqa7/iQPujIWZ28gP2MaIT1RlfyBeNUbH00oalB170QU+whax5izvnxtfYYM59G
UPYAjsUtwgp49Tzv1vLnEUcPnW8CwKD1SEiegjs6LUBV4nwtKM4Eya82wvMY/TSn
wxLRtJi/flMlpvJk8Yw3hIQ5PYx/QkGyoXgacfI9y6BtbmCMjfs/vg5ZScryuhEF
+qX9CHKWyfWnYKl/m6fi9Ld1p2JjncuRjQDSlyJvqsz0E6JaO2koQh1+omsnSGJP
2IrEgKat4eNo4cIM9EcDsaTJU6c1YvmySJDol8eU/Q9Or8NHkwo=
=RjQy
-----END PGP SIGNATURE-----

--sS2FZy5h4YNQiQJ+--
