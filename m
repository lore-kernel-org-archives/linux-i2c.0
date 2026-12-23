Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067079;
	b=W8ZiF0A2rOl/yyhrT586XWfT/1loHcHEmJlbDXJM8NFDKkWKXfX5iaeASIwh3YNvRLZP
	 T2FSeOIhsT0o4rNXEQpLk2R2nx6b6kG60cojBjpX27/F/gKt8rG7taGjUPqSemf8xk7nO
	 IKi+t/6Ss5GKoGhRU2UPC7RiQbOhInVj191fWD2LQswwn6KdnU5LztERsCdF2uZibGrn8
	 Ens6MdRH/rkqGWsapQqTHLo0l95gu0pFW7G/ZDEMxxnKOztgZwPLYhyFY2cWl6a7jN6nW
	 tT7cqIe8lXNbzZoo3oIuYZ5a1SuzX01X+w+QMU2GulfMjoHa6UhtctsZ+JUntwl+zAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hIh/ND6PlAm6MbYrqBPyUrlQHErzl7+vyk8EWendMb8=;
	b=hC13aLeE7FDcRXflAdi+VLv+439nJnd24+tZfRmQR0bIHIWuykn4/JuvOt+3MyoFM+Zs
	 7cEwkrRp2JM3c+hiRlOWz911Dq+H04TEjP55DXOgYNuV9Q2i9+Tr1733FvB658QuyJRZY
	 nR3efSwyy506l/SI7Aj89cQiDvGOuFSahxRmzykTcIopy3uTZjqirwosrAGg0lZ6TmPf8
	 6fpiA0+/qE9BOWTtoV9Rwb8SYjpcpl/4NOV1PuNikPSRihh98PHNh6fihJJOff+fUckcM
	 W5T2CyB46mYCLt+ay2uDmW50eAneZdDdumqgw9jAYw6B+T9kC0S1HHmA9j77uWa0A0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdFrGZhO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46ED0606A31A;
	Wed, 23 Dec 2026 23:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MdFrGZhO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB441F000DA;
	Wed, 23 Dec 2026 23:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798067079;
	bh=hIh/ND6PlAm6MbYrqBPyUrlQHErzl7+vyk8EWendMb8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MdFrGZhO0dUQMiX9A0zVXXv5EFUHhkgZ+15EJWTVdXHtzXIi1/IcnDnFYPq1KdNnV
	 VQ/umxKkX63LzkgQuHa5wPPuAGGEEFlTDq/URD/tU2JT+7eH9o9Gny6/NuGcXgeFoL
	 BzuFCx49iZSpwBqFya0DHyjReg9SkWtUKhdYYfmU9cu2Nk1c6NgX7v8EKRP9LcBZQK
	 m4TYwPpmZpD4KVhjE6KY3PzbWjvmcWhx0iK82Y6olg607UGQgYLtvyHQiPgB/66CkC
	 oPT7SjMFpWbj3f4uFEFqG0lkFw77/bv3wJoGPdBashZkmgy+n8VFB/yd6o7iOwdXcS
	 xrkK29R9dxdlg==
Date: Wed, 23 Dec 2026 23:04:34 +0000
From: Conor Dooley <conor@kernel.org>
To: Johannes Schneider <johannes.schneider@leica-geosystems.com>
Cc: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org, linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: i2c: add NXP SC18IM704 UART to I2C bus
 bridge
Message-ID: <20261223-facecloth-delusion-eb7d3a69f4a3@spud>
References: <20261222234237.4193143-1-johannes.schneider@leica-geosystems.com>
 <20261222234237.4193143-2-johannes.schneider@leica-geosystems.com>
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
	protocol="application/pgp-signature"; boundary="ucKqqBLmm/Y3mRs3"
Content-Disposition: inline
In-Reply-To: <20261222234237.4193143-2-johannes.schneider@leica-geosystems.com>

--ucKqqBLmm/Y3mRs3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 11:42:35PM +0000, Johannes Schneider wrote:
> The SC18IM704 is an I2C bus controller that a host drives over a UART
> with an ASCII command protocol, and has eight GPIOs, described as a GPIO
> controller. It is a child of the UART it is connected to.
>=20
> max-speed is the baud rate the driver switches the bridge to after
> reset; without it the bridge stays at its reset rate of 9600 baud.
> clock-frequency is bounded by the bridge's divider range, 7.4 kHz to
> 375 kHz.
>=20
> Signed-off-by: Johannes Schneider <johannes.schneider@leica-geosystems.co=
m>
> ---
>  .../bindings/i2c/nxp,sc18im704.yaml           | 75 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 81 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/i2c/nxp,sc18im704.y=
aml
>=20
> diff --git a/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml b/D=
ocumentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> new file mode 100644
> index 000000000000..1fe86978e57e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> @@ -0,0 +1,75 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/i2c/nxp,sc18im704.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: NXP SC18IM704 UART to I2C bus bridge
> +
> +maintainers:
> +  - Johannes Schneider <johannes.schneider@leica-geosystems.com>
> +
> +description:
> +  I2C bus controller with eight GPIOs, driven through an ASCII command
> +  protocol over a UART. The bridge is a child node of the UART it is
> +  connected to.
> +
> +allOf:
> +  - $ref: /schemas/i2c/i2c-controller.yaml#
> +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +properties:
> +  compatible:
> +    const: nxp,sc18im704
> +
> +  clock-frequency:
> +    minimum: 7353
> +    maximum: 400000
> +    default: 100000
> +
> +  max-speed:
> +    description:
> +      UART baud rate to switch the bridge to. Without it the bridge stay=
s at
> +      its reset rate of 9600 baud.
> +    enum: [9600, 19200, 38400, 57600, 115200, 230400, 460800]

Missing default I think?

> +
> +  reset-gpios:
> +    maxItems: 1
> +
> +  gpio-controller: true
> +
> +  '#gpio-cells':
> +    const: 2
> +
> +  gpio-line-names:
> +    minItems: 1
> +    maxItems: 8
> +
> +required:
> +  - compatible

The device is pointless without gpio-controller/gpios-cells, no?

Also missing supplies for vdd and vss, which should also be required.

pw-bot: changes-requested

Thanks,
Conor.

> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    serial {
> +        i2c {
> +            compatible =3D "nxp,sc18im704";
> +            max-speed =3D <115200>;
> +            clock-frequency =3D <100000>;
> +            reset-gpios =3D <&gpio1 5 GPIO_ACTIVE_LOW>;
> +            gpio-controller;
> +            #gpio-cells =3D <2>;
> +            gpio-line-names =3D "OC_FAULT", "AL_PWR_EN", "LED",
> +                              "HW_VER2", "HW_VER1", "HW_VER0";
> +            #address-cells =3D <1>;
> +            #size-cells =3D <0>;
> +
> +            eeprom@50 {
> +                compatible =3D "atmel,24c02";
> +                reg =3D <0x50>;
> +            };
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e73a0dd44097..b4374d8cf786 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20487,6 +20487,12 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/extcon/extcon-ptn5150.yaml
>  F:	drivers/extcon/extcon-ptn5150.c
> =20
> +NXP SC18IM704 UART TO I2C BUS BRIDGE DRIVER
> +M:	Johannes Schneider <johannes.schneider@leica-geosystems.com>
> +L:	linux-i2c@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/i2c/nxp,sc18im704.yaml
> +
>  NXP SGTL5000 DRIVER
>  M:	Fabio Estevam <festevam@gmail.com>
>  L:	linux-sound@vger.kernel.org
> --=20
> 2.53.0
>=20

--ucKqqBLmm/Y3mRs3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxTggAKCRB4tDGHoIJi
0pxjAP9afziIXSgs2ryCJ1CL5obFipIkpheKEmJVNZljjVG2CgD8D3wlI2n9hVMk
kJa9WYW8HAUkHetkDQDqr7KWKPEdUg8=
=17yF
-----END PGP SIGNATURE-----

--ucKqqBLmm/Y3mRs3--
