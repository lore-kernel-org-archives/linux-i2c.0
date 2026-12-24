Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101380;
	b=gl09pKtc2CxW+dvrF1W8hkV/KXLAunHNhRid+oLihyujhlz8DH8kcBd0VZxyhdAD7s+e
	 1Tdh+4TmujV2pb9vEJOJr54WQxtkLTvwlfPESz3MYn6Jvy7b1UrTpW0yGQsraClT6WhoQ
	 zjQ/+/ZFEJpmhJumJuapn8DWtFKBGNH7eeECFe5vclvNz3yq8BaWeSeprLLEYEZiQROjT
	 3UVkhfOJ8XlK+zAbf+5QzaZpBp3KRIFVuEoqWeisUve8MulG6xu8pm2C537YTubA5UL27
	 hBtRCF5oq6cIsZ4xh0yOZcPNd3r8Vh5ru9uFPTYNCYx76sYr7iU4J4Ja75+Lw+Vhwww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101380;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bRfGmIMoApjqBx0FIOm43WK9c4T+zHVMxRX6PIZIgD8=;
	b=KYLqC00eIrma/popvr9djBu/O1To1AQdDwRCzRb4zfcdpM/cuWN92NAUMz5Hxzfm2Dzk
	 bu7cFlc1x8jD3wcrgHIkFNy/S+d+nyv1HLXByiCnWVtPPuGHFK7iDuPtKzpwharMkO7Jd
	 PZ4v/wGSnQWfwpIKoAsPUgVtSBClusZ6poD68TPnyVQqSAwHLUP/8ZUiM4NW7gKk25wHr
	 hfyPL7L9hX9ikkXdM/5YcJsPj1V34xoidQnHK+GbyY8ENs5WflYx8ywKnraert2j2nh0K
	 eullXO4jydT//NnQdwM8SqEWkmaObSHqTiU0gOnEgxuRUGYd6Jb9tv+N9sMaOjk3WsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A5Txi/SS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE76606A31A;
	Thu, 24 Dec 2026 08:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5Txi/SS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 128B01F000D9;
	Thu, 24 Dec 2026 08:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798101379;
	bh=bRfGmIMoApjqBx0FIOm43WK9c4T+zHVMxRX6PIZIgD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A5Txi/SSOSX+MlePkgAOjQXp6I8D5XVdfCoDzuItrEdv+vwDwVqlo/ScF4ZVNeGjm
	 NF92EPp4Zihr39oNa2dP4XbJWYuUxSNNBfwya0DJq0XVINHolurWqHxfPocgnJy5Ki
	 8wSVNIbivf3Sudh30Rbo09huCIKkZgvvBqD2u/89JtYFO0tzci3mD7nQdt81t4VjWG
	 T/a8uIhhzsVAmECxAp9w3UqIGK81EUuhOwsB6gPjJ/JGppDH2QWM6r5M/nRjIiYAt2
	 GsP+wHk58BJnUI/I8KFcRcNRkJYHLSvTjiL1vOOLLNVK75tSLgiJ5gNg951hfvz9Wi
	 HVS8HvnzGfx2w==
Subject:
 Re: [PATCH net-next v7] mctp i2c: add sysfs control for mux child netdevs
From: netdev-bot+sashiko@kernel.org
To: kenny_hsieh@jabil.com
Cc: netdev@vger.kernel.org, jk@codeconstruct.com.au, matt@codeconstruct.com.au,
 andi.shyti@kernel.org, peda@lysator.liu.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:36:18 +0000
Message-ID: <179810137864.179043.5098738201634974812@kernel.org>
In-Reply-To: <20261221083509.162474-1-kenny_hsieh@jabil.com>
References: <20261221083509.162474-1-kenny_hsieh@jabil.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch fixes real bugs that predate it, but it ships them
  inside a net-next feature patch with no Fixes: tag.
- [Medium] A sysfs write can create an MCTP netdev for an adapter whose
  device_add() has not finished.
- [Low] The commit message says "The notifier also checks every
  controller on an adapter's root, not just the first, since two…
- [Low] The new ABI doc describes EEXIST and ENODEV as per-controller
  conditions ("already has a network device on this controller", "has…

--

mctp i2c: add sysfs control for mux child netdevs

This patch adds write-only add_mctp_controller and remove_mctp_controller
sysfs attributes to the mctp-i2c controller device. Userspace can use them
to create or remove MCTP netdevs for busses in the controller's mux tree
that have no devicetree node.

It also makes mctp_i2c_add_netdev() skip adapters that already have a
netdev, handles BUS_NOTIFY_REMOVED_DEVICE, and removes netdevs on every
controller that shares a root. It also reverses the order in which the
notifier and the driver are registered.

> mctp_i2c_add_netdev() now skips an adapter that already has a netdev.
> An adapter can be reached twice: by the probe walk and then by its own
> add notifier, or by a sysfs write that lands before that notifier.
> The notifier also handles BUS_NOTIFY_REMOVED_DEVICE, since the probe
> walk or a sysfs write can add a netdev after BUS_NOTIFY_DEL_DEVICE.
> Both changes also close races between the probe walk and the notifier
> that predate this patch.

[Severity: Medium]
Would it be better to send these fixes to net as a separate patch with a
Fixes: tag?

Three changes fix older bugs: the duplicate-adapter skip in
mctp_i2c_add_netdev(), the new BUS_NOTIFY_REMOVED_DEVICE case in
mctp_i2c_notifier_call(), and the removed break in mctp_i2c_notify_del().
The code they fix all comes from commit f5b8abf9fc3d ("mctp i2c: MCTP I2C
binding driver").

Two of the older bugs leak a netdev that holds a reference on adap->dev.

In the first, the probe walk in
mctp_i2c_probe()->i2c_for_each_dev(mctp_i2c_client_try_attach) can reach
an adapter after device_del() has sent BUS_NOTIFY_DEL_DEVICE. This can
happen before bus_remove_device() has taken the adapter off the bus
klist.

In the second, the old mctp_i2c_notify_del() stopped at the first mcli
on the root. mctp_i2c_probe() uses list_add(), so a controller probed
later sits at the head of driver_clients. It then hides the netdev of an
earlier controller.

In both cases i2c_del_adapter() waits forever in
wait_for_completion(&adap->dev_released).

Without a Fixes: tag, stable kernels won't pick these fixes up. A
backport would also have to carry the new sysfs ABI.

> The notifier also checks every controller on an adapter's root, not
> just the first, since two controllers can share a root.

[Severity: Low]
Is this accurate for the add path? Only mctp_i2c_notify_del() changed.
mctp_i2c_notify_add() still stops at the first match:

drivers/net/mctp/mctp-i2c.c:mctp_i2c_notify_add() {
	...
	list_for_each_entry(m, &driver_clients, list) {
		if (m->client->adapter == root) {
			mcli = m;
			break;
		}
	}
	...
}

So an adapter added at runtime with the mctp-controller property still
goes only to the most recently probed controller on that root.

The v6 changelog limited this to "when an adapter goes away", but that
qualifier is gone from the final commit message. Could the message say
that this only applies to removal?

> diff --git a/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
> new file mode 100644
> index 0000000000000..eab8ed8681107
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-bus-i2c-devices-mctp
> @@ -0,0 +1,31 @@
> +What:		/sys/bus/i2c/devices/<bus>-<addr>/add_mctp_controller
> +What:		/sys/bus/i2c/devices/<bus>-<addr>/remove_mctp_controller
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	Kenny Hsieh <kenny_hsieh@jabil.com>
> +Description:
> +		Write-only, on each bound mctp-i2c-controller device.
> +
> +		Writing an I2C bus name such as "i2c-30" to add_mctp_controller
> +		creates an MCTP network device for that bus, and writing it to
> +		remove_mctp_controller removes it. The bus must be the
> +		controller's root bus or a mux child below it. Adding a bus
> +		that already has a network device on this controller fails
> +		with EEXIST, and removing one that has none on this
> +		controller fails with ENODEV.

[Severity: Low]
Do these error semantics still hold when two controllers share a root?
The netdev name depends only on the adapter:

drivers/net/mctp/mctp-i2c.c:mctp_i2c_add_netdev() {
	...
	snprintf(namebuf, sizeof(namebuf), "mctpi2c%d", adap->nr);
	...
}

The comment this patch adds to mctp_i2c_notify_del() says several
controllers can share a root.

Say controller A already owns the netdev for i2c-30, and "i2c-30" is
then written to add_mctp_controller on controller B in the same netns.
mctp_i2c_find_dev(mcliB, adap) finds nothing, so mctp_i2c_add_netdev()
does the following:

- allocates a netdev
- starts a tx kthread
- briefly links the midev into mcliB->devs
- calls mctp_register_netdev()

mctp_register_netdev() fails on the name clash. The function then logs a
dev_err, unwinds and returns -EEXIST.

Userspace can't tell this EEXIST from the documented "already has a
network device on this controller" case. A remove on B then returns
ENODEV.

If the writer is in a different netns, the names don't clash. A second
netdev is then created for the same physical bus under controller B.

Should the ABI doc cover these cases?

[ ... ]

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

[Severity: Medium]
Can this find an adapter whose device_add() hasn't finished yet?

device_add() calls bus_add_device(), which links the device into
klist_devices. That happens before dpm_sysfs_add() and before
BUS_NOTIFY_ADD_DEVICE is sent.

At that point dev->type and the parent are already set. So
mctp_i2c_get_adapter() and the root check both pass, and
mctp_i2c_midev_init() takes get_device(&adap->dev).

If dpm_sysfs_add() then fails, device_add() unwinds like this:

device_add()
  bus_add_device()
  dpm_sysfs_add() fails
    goto DPMError
      bus_remove_device()

That path sends neither BUS_NOTIFY_DEL_DEVICE nor
BUS_NOTIFY_REMOVED_DEVICE. So mctp_i2c_notify_del() never runs, and the
reference held by the midev is never dropped.

On its error path, i2c_register_adapter() then does:

	init_completion(&adap->dev_released);
	put_device(&adap->dev);
	wait_for_completion(&adap->dev_released);

Would that wait forever? The netdev would also stay registered against
an adapter that is being torn down.

Before this patch only the probe walk could reach this window, and only
during controller probe. With the new attribute, a CAP_NET_ADMIN writer
can target any adapter in the tree at any time. One example is while a
mux is being created through new_device.

> +	if (!dev)
> +		return ERR_PTR(-ENODEV);
> +
> +	adap = mctp_i2c_get_adapter(dev, &root);
> +	if (!adap || root != mcli->client->adapter) {
> +		put_device(dev);
> +		return ERR_PTR(-EINVAL);
> +	}
> +	return adap;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221083509.162474-1-kenny_hsieh%40jabil.com
