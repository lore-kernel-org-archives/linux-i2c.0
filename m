Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939197;
	b=B7c7c8bYADCOIEb142BMPiC/7vPI8lUZB/vnPoJMtr3qlGKim9eBaelIAvRoVi1lQ5zz
	 a5E8QOtPM+Xoj2LifR3wkThb9lL5mQeg0dFHUC8DBgoAIebNRtiLcAWd5BAgw8vqoYVuk
	 SE2dmiqo68/SWDEtZLr1thxUa3wUaB2ku2hHb8D38LyrG5hYmq6TdL6NDdEIfDK6erT8A
	 wA//yUo48Eid9AjFsjnXYF++JAsasMiy41z8jhqmXxZllFeow19/qxby6E9Uq4I1exOaK
	 oVHtCLwudrBioyMoerlEMrbFduO/QCDU7159bXfY1IU9yqvMNm2B5w53BwrrE5od+jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l9vBFE4m2y4tu7r91W4tvQyXUgTFgBAQcus/tLeEwQo=;
	b=xvhhNWkBAKRzZYZ6Yd/F5dVc20emDXiBFz1v7iq2/Hnq+glUq7jxMzFs+rhTkAfME7SU
	 igFmxlow70ZNdtiZBGdyZm/JHOB5bKwR4RzBYYaD+PYJyeanJuWX7/h1lp27oUOVwDhDZ
	 J4vST5Ym49hdZ5vnEp1x2zYq7z67PbkFAGHwa3NLof8blubx/9oEryfdS+CndYzEGzu2S
	 TOQyoEGzRMBO9tNO4Djj2g3zkd1IDkoTPHEcI+rMaKJayyZWLbWac8YwIOGkcJSponMFx
	 UEOFMF1DySEkdGi7EFxw46lrB0RnjNDBY6/u6g6kwvJEKPKSpO+KEtX39UyBuh0Gmqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzhM5gmD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19FE606A31D;
	Thu, 10 Dec 2026 21:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzhM5gmD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11BD31F0092B;
	Thu, 10 Dec 2026 21:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939197;
	bh=l9vBFE4m2y4tu7r91W4tvQyXUgTFgBAQcus/tLeEwQo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kzhM5gmDKW8NKeyBDJ6iJidnVZ8Gu3Fu2P2rC+Rcp4Kid/pTnV2PmqboPqfpiwjNO
	 qgtxKrYB9cPS+dnzBZWTOtgTyPGQw1fmLWvMbGk20MPfDnzQSdolhyTJmgKZEgbTkS
	 rd4ncUYxIkvvgL2Ny0vPL0atrWEv4Z8aItZwUjjme3CfZiPZQzoEcSD/wtL3i5j5pS
	 EUZMCALpxWjDXKx3//1R4rDGeCEiu6C6jqZt7J5AUp6vnF+/A9EGlDC3Z4YZ4QIDTs
	 1LyXxZQ9xwnBFgDz8DMS1dMjHMCIqVLZALxS4/3JbQq0eNjEFvmJy07SS/AqcwgHYt
	 BBnAOFxgVkiew==
Date: Thu, 10 Dec 2026 22:46:34 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Kennedy Cheskaki <kkituyi@hotmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/6] i2c: cht-wc: Add Athesi RT80 charger support
Message-ID: <axsdWBTF57fA8VTU@zenone.zhora.eu>
References: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <PA1P192MB32603328C956769A3F243DB8B74E2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>

Hi Kennedy,

Can you please resend this series so that all the patches are
properly arranged in a single thread under 0/6? Something went
wrong and I don't see the rest of the patches.

On Mon, Nov 30, 2026 at 01:08:22PM +0300, Kennedy Cheskaki wrote:
> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.

Please leave a blank line here.

> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>
> ---
>  drivers/i2c/busses/i2c-cht-wc.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
> index 0f1701b..22bf83a 100644
> --- a/drivers/i2c/busses/i2c-cht-wc.c
> +++ b/drivers/i2c/busses/i2c-cht-wc.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/completion.h>
>  #include <linux/delay.h>
> +#include <linux/dmi.h>
>  #include <linux/i2c.h>
>  #include <linux/interrupt.h>
>  #include <linux/irq.h>
> @@ -423,6 +424,27 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>  	.platform_data = &bq2589x_pdata,
>  };
>  
> +/********** Athesi RT80 charger IC settings **********/

Please use read the coding style documentation and use the proper
commenting format.

Thanks,
Andi
