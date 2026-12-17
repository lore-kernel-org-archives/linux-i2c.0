Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482281;
	b=sQ22TxLY01gNGmLBgJl0YooaG5r7A9X6QblSLp2XC3TNSoiq4ULj72PopkY8ApNJz7fe
	 3wh39Jekg3QIIKmps9TuWEXt2itnLEv7rFweh1/giELy5dFLsW2wDHgvxRkReArrikgiw
	 l432m61Zt4tauDee8D3VL+97oXPwkEJkGO5OVnj5W7+nwtLVx6B2aSMMwgaZxUY4lzRF4
	 fAUQmyhEVPTrxYcHlS3EOmtCA8xfO0i3uSepj9TvembJWnRUdmWmwPk3PPm87gf0Dpltq
	 W/WdTj7te0e+cLTTIh3iLjCULjs/SaeIvzKw0XeutF5eNP4iKdoDVgHpG8kNakpBe2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482281;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9jpH84kMGuHZaD3tV4JLvXHcyb7NKHpIHTQ9nN9WyUM=;
	b=gTOsNhVjr7FlGqUH92TIXiFh/O/0IWcd37sExRgpvHo2sGCby23oEAVXAMQ/DEbNVUno
	 /Owdod57MOU6x+A3WyyBOoF/nFL0wfZUYv5zeHxD4WH8ZTNUOxa6la4F4oZArRxJb+LSi
	 ifHabccd1GKaK5FVwYXGPBUGGJbGAUI4cNK0Zn1AUbRvB4BMkaWqPoJTvIqRN3q7PfkK6
	 45rKJyPXo4LV1RTKxWb5dyY+HKLowHWZXE2EhuB2fm6t23eJHj7HF5O0mp9RnvTyCmeVh
	 tW4ym+6I1mfHO4A1VR3O0NZCieeK1QknndG7FmKV43QmVn0ZlAxsoVGlfFW4fAzzgZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHf3UL3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425C0606A31D;
	Thu, 17 Dec 2026 04:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHf3UL3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE6CC1F00936;
	Thu, 17 Dec 2026 04:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482280;
	bh=9jpH84kMGuHZaD3tV4JLvXHcyb7NKHpIHTQ9nN9WyUM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kHf3UL3Yoe8JLtOI/23pNyMQYBIiVsA04LU3iDbFmdSebriq1L9yxF4usgEtcPWoN
	 HnlJreV2LfCrQPgi6xgihmWFykkohbqQeeFgHFc0hWMIoX03EUrhIqn820A5R1y3vK
	 7ex9pNQA0pI3W+M5VWSwqVD5jlbUeZphOI22TuaDK46Ijlm49hf/QK2tNa/W9lY2ih
	 0Qvc8X3t5xoZ8wiKew2hTdfRL6dLj3fcBmrAI1mOs5JsWqWl7WKytJAn4z0hccXcDh
	 avVBxD5l6vf21y3nTerLFFJEYD5xqSEGMps7Tam5GmiCsaDuataX/pQT7WW/G6OyTM
	 yVNzeUhTf5/7g==
Subject:
 Re: [PATCH net-next v6] mctp i2c: add sysfs control for mux child netdevs
From: netdev-bot+sashiko@kernel.org
To: kenny_hsieh@jabil.com
Cc: netdev@vger.kernel.org, jk@codeconstruct.com.au, matt@codeconstruct.com.au,
 andi.shyti@kernel.org, peda@lysator.liu.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 04:37:59 +0000
Message-ID: <179748227951.3147.8957933541790310467@kernel.org>
In-Reply-To: <20261214043546.922299-1-kenny_hsieh@jabil.com>
References: <20261214043546.922299-1-kenny_hsieh@jabil.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A write to add_mctp_controller can create a netdev for an
  adapter that is still inside device_add() and has not yet sent…
- [Low] The patch fixes real bugs that predate it, but it has no Fixes:
  tag and is bundled into a net-next feature.
- [Low] The new ABI document (Documentation/ABI/testing/sysfs-
  bus-i2c-devices-mctp) says "Adding a bus that already has a network…

--

mctp i2c: add sysfs control for mux child netdevs

This adds add_mctp_controller and remove_mctp_controller write-only
attributes to the mctp-i2c-controller device. Userspace can use them to
create or remove MCTP netdevs for I2C busses in the controller's mux tree
that have no devicetree node. It also skips duplicate adds, handles
BUS_NOTIFY_REMOVED_DEVICE, checks every controller on a root in
mctp_i2c_notify_del(), and reorders notifier and driver registration.

> diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
> index f9a8c4e829e66..fc3a164b3e6bd 100644
> --- a/drivers/net/mctp/mctp-i2c.c
> +++ b/drivers/net/mctp/mctp-i2c.c

[ ... ]

> @@ -1117,6 +1128,79 @@ static void mctp_i2c_remove(struct i2c_client *client)
>  	mutex_unlock(&driver_clients_lock);
>  }
>  
> +/* Returns the named adapter in mcli's mux tree, with a reference held */
> +static struct i2c_adapter *mctp_i2c_find_named(struct mctp_i2c_client *mcli,
> +					       const char *name)
> +{
> +	struct i2c_adapter *adap = NULL, *root = NULL;
> +	struct device *dev;
> +
> +	dev = bus_find_device_by_name(&i2c_bus_type, NULL, name);
> +	if (!dev)
> +		return ERR_PTR(-ENODEV);
> +
> +	adap = mctp_i2c_get_adapter(dev, &root);

[Severity: Medium]
Can this leave a netdev holding a reference on an adapter that never
finished registering?

bus_find_device_by_name() can find the adapter once device_add() has
called bus_add_device(). That happens before BUS_NOTIFY_ADD_DEVICE is
sent, which is the window the commit message describes as "a sysfs write
that lands before that notifier".

If dpm_sysfs_add() then fails, device_add() unwinds without sending any
bus notification:

drivers/base/core.c:device_add() {
    ...
 DPMError:
	device_set_driver(dev, NULL);
	bus_remove_device(dev);
    ...
}

Neither BUS_NOTIFY_DEL_DEVICE nor BUS_NOTIFY_REMOVED_DEVICE arrives, so
mctp_i2c_notify_del() never runs. The midev keeps the reference taken by
get_device(&adap->dev) in mctp_i2c_midev_init().

i2c_register_adapter() then waits in its error path:

drivers/i2c/i2c-core-base.c:i2c_register_adapter() {
    ...
	init_completion(&adap->dev_released);
	put_device(&adap->dev);
	wait_for_completion(&adap->dev_released);
    ...
}

That wait has no timeout and doesn't complete until the mctp controller is
unbound. Meanwhile it blocks the mux driver's probe, or the userspace
new_device write, that was registering the adapter.

remove_mctp_controller can't clean this up either. After
bus_remove_device(), bus_find_device_by_name() no longer finds the
adapter, so the write returns -ENODEV.

Should the add path only act on adapters that have fully completed
registration?

> +	if (!adap || root != mcli->client->adapter) {
> +		put_device(dev);
> +		return ERR_PTR(-EINVAL);
> +	}
> +	return adap;
> +}
> +
> +static ssize_t mctp_i2c_controller_write(struct device *dev, const char *buf,
> +					 size_t count, bool add)
> +{

[ ... ]

> +	if (add && mctp_i2c_find_dev(mcli, adap))
> +		rc = -EEXIST;
> +	else if (add)
> +		rc = mctp_i2c_add_netdev(mcli, adap);
> +	else if (!mctp_i2c_find_dev(mcli, adap))
> +		rc = -ENODEV;

[Severity: Low]
The new ABI document says:

    Adding a bus that already has a network device fails with EEXIST, and
    removing one that has none fails with ENODEV.

However, mctp_i2c_find_dev() only walks this controller's mcli->devs. The
comment this patch adds to mctp_i2c_notify_del() says several controllers
can share a root and any of them can own the netdev. For example,
i2c-stm32f7 accepts more than one slave registration.

Say controller A owns the netdev for i2c-30, and i2c-30 is written to
controller B's attributes. What happens then?

For add_mctp_controller, the check passes and mctp_i2c_add_netdev(B, adap)
runs. In the same netns, registration fails because the name "mctpi2c30"
is already taken, so EEXIST comes back only by accident. From another
netns there is no name clash, and a second MCTP netdev is created for a
bus that already has one.

For remove_mctp_controller, the write returns ENODEV even though the bus
has a netdev.

Should the documentation describe these errors per controller, or should
the checks look at every controller on the root?

> +	else
> +		mctp_i2c_remove_netdev(mcli, adap);
> +	put_device(&adap->dev);

[ ... ]

> @@ -1130,6 +1214,8 @@ static int mctp_i2c_notifier_call(struct notifier_block *nb,
>  		mctp_i2c_notify_add(dev);
>  		break;
>  	case BUS_NOTIFY_DEL_DEVICE:
> +	/* A sysfs write or the probe walk can add a netdev after DEL_DEVICE */
> +	case BUS_NOTIFY_REMOVED_DEVICE:
>  		mctp_i2c_notify_del(dev);
>  		break;
>  	}

[Severity: Low]
This isn't a bug in the new code, but it's a question about how the fixes
are routed. The commit message says:

    Both changes also close races between the probe walk and the notifier
    that predate this patch.

At least one of those races looks like a reachable hang on the
devicetree-only path today. device_del() sends BUS_NOTIFY_DEL_DEVICE
before bus_remove_device() unlinks the adapter from the bus klist. That
means the i2c_for_each_dev(mcli, mctp_i2c_client_try_attach) walk in
mctp_i2c_probe() can still reach the adapter:

device_del()
  bus_notify(dev, BUS_NOTIFY_DEL_DEVICE)
                              mctp_i2c_probe()
                                mctp_i2c_client_try_attach()
                                  mctp_i2c_add_netdev()
                                    mctp_i2c_midev_init()
                                      get_device(&adap->dev)
  bus_remove_device(dev)

Without the REMOVED_DEVICE case, nothing removes that netdev.
i2c_del_adapter() then blocks in wait_for_completion(&adap->dev_released)
until the controller is unbound.

The mctp_i2c_mod_init() and mctp_i2c_mod_exit() reorder below also changes
existing behaviour. The old exit path unregistered the notifier before
i2c_del_driver(), so adapter removal could be missed during that window.
Only the v6 changelog describes this, and that text is dropped when the
patch is applied.

These fixes are bundled into a net-next feature without a Fixes: tag, so
stable trees won't pick them up. Could they be split into a separate net
patch with a Fixes: tag against the original "mctp i2c: MCTP I2C binding
driver" commit? Could the init/exit reorder also be described in the
commit body?

[ ... ]

> @@ -1167,12 +1254,13 @@ static __init int mctp_i2c_mod_init(void)
>  	int rc;
>  
>  	pr_info("MCTP I2C interface driver\n");
> -	rc = i2c_add_driver(&mctp_i2c_driver);
> +	/* The notifier must outlive the sysfs attributes, so it goes first */
> +	rc = bus_register_notifier(&i2c_bus_type, &mctp_i2c_notifier);
>  	if (rc < 0)
>  		return rc;
> -	rc = bus_register_notifier(&i2c_bus_type, &mctp_i2c_notifier);
> +	rc = i2c_add_driver(&mctp_i2c_driver);

[ ... ]

> @@ -1182,10 +1270,10 @@ static __exit void mctp_i2c_mod_exit(void)
>  {
>  	int rc;
>  
> +	i2c_del_driver(&mctp_i2c_driver);
>  	rc = bus_unregister_notifier(&i2c_bus_type, &mctp_i2c_notifier);
>  	if (rc < 0)
>  		pr_warn("MCTP I2C could not unregister notifier, %d\n", rc);
> -	i2c_del_driver(&mctp_i2c_driver);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214043546.922299-1-kenny_hsieh%40jabil.com
