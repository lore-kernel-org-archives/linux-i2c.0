Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280704;
	b=JQJqNYzeuBk6LG5PpoS0uWA/AvKbUUxTc76M5A1wHKutKGl+W3yzQvSRdz2xjTlu2Vri
	 IrqJEu8CfpnROMu20a5ux640i5/C5x8h8WbRU0WYmxSdZ4ShK/JMPzcohomz9q5r0rHCk
	 9y3YhshJuusgG/TW2pBV7f0AvKVV8/uPeTcJbhDPrHA7e5AHM9Sg79wG1ll08leJnpbav
	 aw3N1pTMMELh2Vdmt8QuNX7KRggg8MuczEwNXiSFtbdVADy5UCwxwbs6m7YWRMkXhmwCx
	 A0G3ZDkb/ZL/KDOqXTY0SPbEpKLpCrajRU12g2uOASAPng+mAcJXArfvein6S1auTQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cl3ohFWsJYR4O0ij+L1P7EYjy98qvIdWDLSllNJwntE=;
	b=tZbWxxy78qonDcTuf4ec6CMdY9l5pF4dXla3jlaArz1mV93gXmabwdK/QF/AsZD2EesZ
	 zTD5Or1mEh5UqN05dDdckhi4F3qV5Ypu3ogKj3e+R32K6bUAwvBi4JTps8EItkBXUMXIM
	 ChD3ewMJ8YfclllRzkU/RKFTkb8MO9W9yGe5pG9FSGjXdAHtGb++v6HLpx4GNP/0q0sE4
	 8V9hmScVQI6ra/jrt/1yTvlcO65cpJBF0SE1PfZ0mYtgxtlQtLz+e5xVPaarsrIU2Uc3V
	 SxLVRRIgx6D9Np1FTZ5x28/b5ZQuKjInl94mr9KZYkwNjGD56N2MEz7W9E99fgEwzcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsara.com;
	spf=pass smtp.mailfrom=samsara.com;
	dkim=pass header.d=samsara.com header.i=@samsara.com header.a=rsa-sha256 header.s=google header.b=d3L2qYEB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E7DA606A321
	for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 20:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E7DA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=samsara.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsara.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=samsara.com header.i=@samsara.com header.a=rsa-sha256 header.s=google header.b=d3L2qYEB
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716c0217635so72737eaf.0
        for <linux-i2c@vger.kernel.org>; Mon, 14 Dec 2026 12:38:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280703; cv=none;
        d=google.com; s=arc-20260327;
        b=MSShQUTMDX1iVp/CKuaux1MQWtLigRzCZ9ksaxi7E551egwFUDY/v11kAX5jdECuQd
         EDvofk1CDE2mSB/Ipif9ZtiCTaIULCUCwwdI7sEB0DNRG4AlxDSvH6FX58LqQJyaEieD
         HYqB7wdci2B5nbyCF00zZp4Wx8bdBBKwGis0ueTd8ilTN2ZBzAcaVDIPM7h1P9gIv44M
         TJddfZM0+0BiTAdQj2T7a5MkQgckeUE5Ia0+PKp1w7OyrJlaQRAZraxg+DNkRt7kkjoL
         teN4av6rk0F8UFvLkzuCVdyAj0/iz6k7HhGp/gCeaIJPeaSVqByRD1Z0f6GJXcssZDiC
         97eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cl3ohFWsJYR4O0ij+L1P7EYjy98qvIdWDLSllNJwntE=;
        fh=mMZWHrvqu8cnJ8fdVftt/PHj/IgSruqIAT3fcHcDpMY=;
        b=SEFq2MYfXuWtxLuMADZG2xhHmqeeO6P0q2Aw5wGgu584LlbrzZq98wzzjHIaNdtAsr
         oBA77jR/TnNVuEat4ApEBmu3XJhyGhPk0sWggthGW6LJhXGUsjBhrwKGAO/xKqIZ79gj
         mov5krh03dk9yZByxbAWva8/35p56U6DLHIQ9aON57QApTEUN9Wz07E+O0SBBo6NcfMs
         AqpXDI0Qo/N2sqJhzec1t4I5fKVwuHTvq1eRCJbEDd4Q5Z/7ElCJcH+FENIfMozczzcx
         KoOYtoW7TPvpK55Wd2m+CHBVZnPVfzeoekRY+b283c4SkiQFFBznq+6s1X2CLEM9am4u
         U4bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=samsara.com; s=google; t=1797280703; x=1797885503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cl3ohFWsJYR4O0ij+L1P7EYjy98qvIdWDLSllNJwntE=;
        b=d3L2qYEB+/9nbk5US01lPBSEmM6266lzkFRhmbMpf3voR6nDawEF3hDicMODQUNZP7
         Dsbq/OyTjMNn5BFZvwow0P6aiz/MUwspQPpe5NxtYWzPbiuHPIu27Kowt1fZ7FHqkkYO
         oMmg/Ce8HaxOSea4fHryI8otjrTP3xNQHcwmn+Ux66gA8Q1HYaXrGDks5fEiOx/mmJZu
         nsgNYCcy4izdh3v5mj+ZtlmnE6FbINEcxjpu71QUcaOTkBMdlKDjLB6zM4bMw1m0RMfY
         04nzlihv0L5rqdtQ+PNRfSrhnudnzDqDDatY0h03LjYn/nUE7PtksYBz64u2m5UG+gH9
         tswg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280703; x=1797885503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cl3ohFWsJYR4O0ij+L1P7EYjy98qvIdWDLSllNJwntE=;
        b=aOxKlP6lJ3yuRkXAjqFAxF2zfuPiP0OkMPj8c9wcXvCS9NDDjFRQzXhxUQzCRqtYlN
         cM9oZ46BHEisg1P5EboRaFexicI57rTu+5jkVKYJXGQ5+nZvOjBXFWzweu90AvzpwEVA
         HD18FuXbw1fktydqRtmyIFJ8uRyMbOzvfESmr0o9xmboEPjMGlBWv7/A7fok+gJ+uvhD
         7RvfC4x1UasBOmr23Fzo4iV7VcztTGaN4470RcmY+EcXtCm7VPOLeZoZPuF6XHnNDMGI
         nFKgTLvHM+I83G4oMpObwgdKkTr3WtW32qCLwufC/pHw3vphNkaanyk2a7P61L4AmY6N
         4gug==
X-Forwarded-Encrypted: i=1; AL+hErF6mBOVXKeRYoqETf2av7N4/PT1QKoSByFy6yVKht+s6y4MveL2wOVTTvJdd7H89f0rQVNOiRMWxFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b1gqh2buGursDBT6AOasvXF6T8zKVrhcAndE7AA6brwoGcU6r
	/DnEnBeNaA5aoaHoMp3rlzR5X6K+60BCLjEqRVXaKn5b3917mZPOKmFI8+B6Bv8q6HPxIDVzFFs
	222JOL8zp1rg1Tuu0/N/oXlxhK0kfRBu26EkNrqYEVdvfL2k/3zHOIBYc
X-Gm-Gg: AZFdTZfIBtOIfbui04yhiVn0dbnIJfLJXPpDe8VNEl0CL3kixjwChdgGXDYd49pTGN6
	HGK5BiHNHljh4Y4r6S2BqIkd9xgF/ZAva00XXhBVfQjO/6HhpsZnqpZV3gnwU7/tETHZ8tUS3qx
	utoBMcQuF3sW+GsoUZu5tqsKOReqUdzuGA5UhgCX0WYMHaqv92JLCo3d5vpVKQhB63+UfoEayPn
	ed0YeF6B7ZuE2+L56jPzc4HLXtNy4+4aMFATgxpcJYqRo/56ezB7v5y++eTmzLhUiorIGSIOGkl
	29wjtHJtt1w05j/1BSyAuEB7dee/xu82LSvA4KvD1OthEbVaRxZCQEYyq/WBn4xeUzOjyrstvqW
	b7KEki4JxOCq+H4PdvvTXNwnTuV62Ocma1Asl/+un4gZ79nIfz61pDoXoxpU0ZvwAWPKc
X-Received: by 2002:a05:6820:1ca2:b0:71b:d841:8ff with SMTP id
 006d021491bc7-71dbae641b5mr169306eaf.49.1797280702843; Mon, 14 Dec 2026
 12:38:22 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DM6PR17MB3946A8A6E1893A4AB8FCB141C7512@DM6PR17MB3946.namprd17.prod.outlook.com>
 <ax-BjoG3RstEuS0x@vireshk-B250M-D3H>
In-Reply-To: <ax-BjoG3RstEuS0x@vireshk-B250M-D3H>
From: Gavin Li <gavin.li@samsara.com>
Date: Mon, 14 Dec 2026 15:38:11 -0500
X-Gm-Features: Aa3M54rUclt9V6tzd9RcM-VcIxml3NzHKa1XfaXVjAsPpUmyIrwjRsG8GXIS8X8
Message-ID: <CAKvMnUVBFpCbDf5sp1G_N41QRcXgOooL1c+KJ4Hhjw3Q8KaaDg@mail.gmail.com>
Subject: Re: i2c: virtio: buffers freed while device owns them after signal
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: "Cohen, Arad" <arcohen@akamai.com>, "andi.shyti@kernel.org" <andi.shyti@kernel.org>, 
	"security@kernel.org" <security@kernel.org>, "Morag, Shahak" <smorag@akamai.com>, linux-i2c@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Viresh,

I ended up putting into production my patch that simply replaces
wait_for_completion_interruptible with wait_for_completion. This sufficient=
ly
addresses my issue of preemption via SIGURG when using i2c via Go.

This seems like something that should be addressed by the host virtio
implementation rather than the driver. Adding a timeout here hurts actual
use cases where a slave device emulates clock stretching for a long finite
amount of time.

Best,
Gavin


On Mon, Dec 14, 2026 at 12:41=E2=80=AFAM Viresh Kumar <viresh.kumar@linaro.=
org> wrote:
>
> On 13-12-26, 09:44, Cohen, Arad wrote:
> > Hello Viresh, Andi,
> > Since a663b3c47ab1 ("i2c: virtio: Avoid hang by using interruptible
> > completion wait"), a signal during a virtio-i2c transfer makes
> > virtio_i2c_complete_reqs() stop waiting, but it still releases the
> > DMA-safe bounce buffers, and virtio_i2c_xfer() then kfree()s reqs[].
>
> This has been pending since long now, I think we need to get something me=
rged
> first.
>
> This was the last discussion we had around this.
>
> https://lore.kernel.org/all/yaeiwzxxh42y3oxiro5uxaxbvralwqxweb6cx4vzwx4y7=
nards@cysus3gbvple/
>
> Either we implement this (timeout) or just revert the commit.
>
> Gavin / Andi, are you guys still willing to fix this ?
>
> --
> Viresh
>
> > All of these are still queued on the virtqueue. When the device later
> > completes the requests it writes into the freed buffers, and
> > virtio_i2c_msg_done() calls complete() on the freed
> > reqs[i].completion. This is the same buffer-ownership problem that
> > 84e1d0bf1d71 ("i2c: virtio: disable timeout handling") addressed for
> > the timeout case.
> > The same happens without a signal when a message of a multi-message
> > transfer fails (e.g. NACK): since a663b3c47ab1 the later requests are
> > no longer waited for either. I found this by reading the code; I did
> > not reproduce it.
> > This was found with AI-assisted code review. I am reporting it
> > privately: the proposed fix is attached
> > (0001-i2c-virtio-keep-requests-alive-until-the-device-retu.patch)
> > and has not been posted publicly. I can send it to the public list
> > whenever you prefer.
> > The reproducer is attached as well.
> > Affected versions
> > Tested on mainline b83b037f934e (v7.4-rc6). Introduced by
> > a663b3c47ab1 (v6.16, tagged for stable v5.16+).
> >
> > Location
> > drivers/i2c/busses/i2c-virtio.c: virtio_i2c_complete_reqs()
> > (wait_for_completion_interruptible(), then i2c_put_dma_safe_msg_buf()
> > for all requests), virtio_i2c_xfer() (kfree(reqs)),
> > virtio_i2c_msg_done() (complete() on the returned token).
> >
> > Conditions
> >
> >      *
> > A guest with a virtio-i2c device (CONFIG_I2C_VIRTIO).
> >      *
> > A task doing a transfer on that adapter receives a signal while
> > the backend still holds the request. Via i2c-dev this needs access
> > to /dev/i2c-N, which is root-only by default.
> >      *
> > The backend completes the request after the guest gave up.
> >
> > What I observed (unmodified b83b037f934e + KASAN, QEMU 8.2.2 TCG,
> > vhost-user-i2c-pci, backend completing each request after 3 s)
> > [] round 0: I2C_RDWR returned 0 (errno=3D0 -)
> > [vhost-i2c] completed head=3D0 (used_idx=3D1) after 3.0s
> > [vhost-i2c] completed head=3D1 (used_idx=3D2) after 3.0s
> > BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x38/0x60
> > Read of size 1 at addr ffff8880107c3020 by task swapper/0/0
> > Call Trace:
> > <IRQ>
> > _raw_spin_lock_irqsave+0x38/0x60
> > complete+0x1d/0x200
> > virtio_i2c_msg_done+0x66/0xb0
> > vring_interrupt+0x268/0x560
> > vp_vring_interrupt+0x82/0xf0
> > vp_interrupt+0x5b/0x140
> > ...
> > Allocated by task 113:
> > __kmalloc_noprof+0x299/0x6d0
> > virtio_i2c_xfer+0x92/0x1c0
> > __i2c_transfer+0x4e5/0x1c80
> > i2c_transfer+0x174/0x300
> > i2cdev_ioctl_rdwr+0x2e7/0x5b0
> > Freed by task 113:
> > kfree+0x301/0x570
> > virtio_i2c_xfer+0xc4/0x1c0
> > __i2c_transfer+0x4e5/0x1c80
> > i2c_transfer+0x174/0x300
> > i2cdev_ioctl_rdwr+0x2e7/0x5b0
> > The buggy address belongs to the object at ffff8880107c3000
> > which belongs to the cache kmalloc-1k of size 1024
> > This needed kasan.fault=3Dpanic: with kasan.fault=3Dreport the CPU keep=
s
> > spinning on the freed lock with interrupts disabled after the report,
> > and the report never reaches the serial console.
> > Reproducer (attached, throwaway VM only)
> > slow-vhost-user-i2c.py is a minimal, well-behaved vhost-user i2c
> > backend that answers every request after 3 seconds (like a slow or
> > clock-stretching bus). poc.c sends one I2C_RDWR with two 512-byte
> > reads on the virtio adapter and interrupts it with SIGALRM after
> > 300 ms (no SA_RESTART), then sleeps until the device completes.
> > run.sh builds the initramfs and boots the guest:
> > ./run.sh /path/to/bzImage
> > Guest config: defconfig + kvm_guest.config + KASAN + I2C_CHARDEV=3Dy
> >
> >      *
> > I2C_VIRTIO=3Dy. Build: gcc -static -O2 -o poc poc.c
> >
> > Fix (attached: 0001-i2c-virtio-keep-requests-alive-until-the-device-ret=
u.patch)
> > "i2c: virtio: keep requests alive until the device returns them".
> > The requests and (now always used) bounce buffers are refcounted,
> > and every request the device still holds keeps a reference. So an
> > interrupted or failed transfer no longer frees memory the device
> > still owns, and the wait stays interruptible. Tested in QEMU on a
> > KASAN kernel with the reproducer: the device completes the abandoned
> > requests without any KASAN report or hang (3 runs).
> >
> > Mitigation
> > Do not give untrusted users access to /dev/i2c-N of a virtio-i2c
> > Adapter.
> >
> > Thanks,
> > Arad Cohen And Shahak Morag
