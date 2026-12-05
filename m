Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796509345;
	b=y+IyklWHrtfmIDoajknl2sw4ZQ83hhIs+LSFDMx8Gr8541qEe82n4yzNiNZcuHMtoYXO
	 bRRZUDi/SuEnkAoWP8KzEbj8H1UYziPLK+ftTUu89ho4+IgzsiWhCT1v6+JIWzzq7pwCf
	 4aEJI3MXX50A0J9Ctk0+ySfILfluZzWBq/Lomff2AK05iqU1UnUaIKaBLIAksnukg7sxj
	 TJmiTFxAOJsASGo17er3mXIyfUVBbequdWo5AzPnZZsYy21HnV/7TyhZkoRFFZEMEm/I2
	 NXLeyajK6B/IYvp0H+lAZFiR+FPcf0Bo1dZWfYemJMhqJJvo8fSo+K03lK49ZKB1Txg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
	b=upQhhhr7QU8v0aQ0G+mdbIEWAUxOMpexbe05+mRry7YAt8UI9zsro6lqmHSgTNf1rYGF
	 YJ5mh8aS95f6MW3yed5hwh1yiTR4558zEMbxsuISb2/conmCC/+xQSJI/f6q2c1iq2JfO
	 w9GHN+gaw5I4sLP23YxhJByhvoiVoPqEDqh4E5O/lxDcqZ0YH9jU+bwSfI9hOjJl6PV/l
	 gpooYKTEB19NZI7ioPKXlBF2tj22cQjyMdSq8cBHcN8OGECNays0nMv6H7dbfrfMo36e8
	 ZXpOjlC7eAQeD+PIQJY07nbamyaMLlDTg0JXImr9xGC6LHEm6ihh/+bfOsdLVoPx0zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9MaWDSB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913B6606A686
	for <linux-i2c@vger.kernel.org>; Sat,  5 Dec 2026 22:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913B6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9MaWDSB
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71aea92f666so1216531eaf.2
        for <linux-i2c@vger.kernel.org>; Sat, 05 Dec 2026 14:22:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796509343; cv=none;
        d=google.com; s=arc-20260327;
        b=Kf3UCeyuGQQEPkhaSanJh5PhoVMRmjDFfVpJuN7tl3PWW/N+JVOPXJ/FvrBsA31rtc
         aEWXJb8IfoRVXrs0Es2pFIFA1atkuxWbZyVxz7XNC6ZXEBbDrkSPw5GLzzXNmYMGpKkd
         S5W/uGobqIi66x4uaej/S+vAxL8QyVQTH3TPE4w+BTF+9Puye1Kzhx2msuD7YCMVWZYy
         emLvh175eH34gbTx2i76o0n8cmJmriTRZ4zTiyXNd/iqQLxTUryeoIfFKxptZ13/soas
         n+3zggU80a5+/Lp+lmTg1rYNCn6yHIfQlk333hV+WCVD1Vpg16E6YrmgZhFNpw+5ulNF
         sxog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
        fh=Wxuh1yhE3AfH2IyoO9R+PEfV9VxuKL0goQTM4z7qCNE=;
        b=HYpJNLMrsQ9TMq4eUXj1D4Y/tueqDXnqoZEUJSsEEpluD0PE4xVuHJk1oIBX4cr6gG
         9goT6bnSwCHlMbmmLlsRydHA3ClyOVedPMndCKpvyhcOTZsQA16txwkBLMu7oobhunjw
         s0fmsiisQh3JyA8Lci56FnHxwD8kdm6dmN6tRZ7tGdZ4o4FOWGtA/Ub8SgmczdXFS/Ip
         YQosufD4bJ0ksqZv4sNoEuAuIhIxQxWLnIkhOybakSQbGh+ahSJ2ln2mBqPI9t/5dTRW
         KFMFctgoC82/NT9cp/bhCOBhpyQV3eF0XS0SJTtq2gqTcZCxa28rm+SOt5sXSAopy5Rs
         sioQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796509343; x=1797114143; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
        b=e9MaWDSBr9sUZueuYrLQMnnwbdSbbXrqYPQz7M6eRkXjEJiFOE2kcMSY56K9iPbvQa
         qDRraeLxB59/M5DQ4k/SUCtv9roEts2FRA5KKsau2B7FqwhzwXJEDefh5omkvbBqBkiA
         +XfqtnTNfyc983YdTdxzvm7sO56pyBBCni+Ksxab3M7f3Ec2NgeURrnFHGr9zxs/V0gu
         Ew9FJdQ11YYGt6G+rub1R0sf3NzQ9kaK+nMLSe4sDuavyH1pmvfcSgch276rsFaMiN1b
         Z1COv+Ub29MYczLo3Ra196bKwO1UCdy1gY1IzbZvJXX90zIwK367z4H4DeVKg9MQk8pb
         Rzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796509343; x=1797114143;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71A33PR6f2Lyk/L/L2XSoFvmYnseMCt3BZSMAT1VpNU=;
        b=oGLU0i8LnpDcoiW20VBdwIfPKgmpjcS/WNd5ehfsSD381xZAhnLawM6g81yw0VGfOU
         PqPzOjs2WX8ial6MLpxHTmrjWI2ccIlgDO7CGPWFY1E6QlJ8bmS1Run1wvOUObswBNol
         VJg7tHF85HA53JtEAtKUOOVzJGpK9v9gooONyHoNK5b34J2NnPJ9zYoNp8LBcQrLWmHy
         oTvhuZK40k802NJ2ozmjqMKDWj7Ij+O3mH5TIZsWN2/yuETUwX35nVZz9LeeS6sQq96J
         9IfWd4P6aLpXvqh64SS4lQmmHcHdlP+LpqnJKMg2elBcMxU51cSZ5lcnbdEhsErFyY//
         zHVA==
X-Gm-Message-State: APuU4Z+X5z+dQKP/h8U6BnL5ej5FqVn051QCpElSAs35KEvcpgFkiJO1
	5oo98jt3q6vSsYGOxz+bIWcWm9gSu7/jHinQy2CiH26AuM51MStZaMlvSFyJ2jHBnN4/dUQzvVQ
	eQNq0Jm6zjQARRjNP23TLVNW1sZYBHp9Uwn3G
X-Gm-Gg: AZFdTZeJNZ6iwMBMIvVoDFqjPgL4w78JPtD/X5C9rvW6e8FHaHSM9EIvdDCofJOxeWt
	MRcZVGLsz9gG2+8voA3Xvbq04WeTZi38yE32YJ2I1Z0cwIQ1XG9mb9sS2NnjCBXIUiwGMHSvGus
	W8Q0M6rIFgJ2RPfA1bGRWseaRJbUwCd++69jIuPVFv63CZD6197awis0Kh34LJJO4i1kwFc36IX
	GXcsaoT3SFb1Sla8/2k8j1WbLRMH/0QMbR3QDV1jsSU6nj7HQL0xXCYYN+M+/jNNM+7sJdiD1jz
	FeEiAxpyYD+I1NqrOWfOdGwD9vnThgMA/MOcwbZwFknkY6dx10r1YQzXfcyG9rCX2BTRGg/10Pt
	6Du76p27xed3Ectnbq1g8+mmAhXo9wH+jDUMQPPQyHy2Kzqel8ymHkWHD9XMjr+nAhS7ru53aeY
	Kkacua9el8fSJRber37hPYSSmaEEG/7C7A3ZMnslTMPsdqt59YkPNjMXac0+up9BrlV5ee6VlZL
	LlW/q6Lp0oTAq64jXHiJ2BB/C9fLoE+/L1qyVKrC+0BJonyXziDJj75
X-Received: by 2002:a05:6820:1518:b0:71a:e0bd:acff with SMTP id
 006d021491bc7-71bf203dfa5mr5520859eaf.30.1796509343322; Sat, 05 Dec 2026
 14:22:23 -0800 (PST)
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matti Paksula <matti.paksula@gmail.com>
Date: Sat, 5 Dec 2026 22:21:57 +0000
X-Gm-Features: Aa3M54ojKrDj6uwww_wySocrRlL2aiDaHcg2lhWG8JmB4TJYtnp2ri35URFqUV0
Message-ID: <CABE=HBmmH_88d7CVhehXUV-DCCNM=Fepqw_s7i67xtA_AVFm8w@mail.gmail.com>
Subject: i2c: designware: Panther Lake (8086:e451) + Sensel SNSL0035:00 lost
 arbitration / controller timed out and unkillable unbind deadlock on reboot
To: linux-i2c@vger.kernel.org, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a set of related issues on a Lenovo ThinkPad X1 Carbon Gen 14
with an Intel Panther Lake LPSS DesignWare I2C controller (8086:e451) hosting
a Sensel haptic touchpad (SNSL0035:00, 2C2F:0035):

1. Back-to-back HID feature reports trigger I2C lost arbitration (-121).
2. The I2C controller can wedge permanently with "controller timed out" (-110).
3. Unbinding i2c_designware.3 while wedged spins at 100% CPU, ignores SIGKILL,
and deadlocks kernel_restart() / device_shutdown() on reboot.

Environment
-----------
- Machine: Lenovo ThinkPad X1 Carbon Gen 14 (21V7CTO1WW)
- BIOS: N4OET56W (1.19 ) 11/11/2026
- OS: Fedora Linux 45 Workstation (GNOME Wayland)
- Kernel: 7.3.6-300.fc45.x86_64 (#1 SMP PREEMPT_DYNAMIC Mon Nov 23
18:24:22 UTC 2026)
- I2C host: 0000:00:19.1 [8086:e451] rev 01 (intel-lpss -> i2c_designware.3,
IRQ 21, ACPI \_SB_.PC00.I2C5, default power/control=auto, d3cold_allowed=1,
autosuspend_delay_ms=1000, no PCI FLR reset)
- I2C device: i2c-SNSL0035:00 (Sensel 2C2F:0035, i2c_hid_acpi + hid-multitouch,
GPIO IRQ 152 intel-gpio 18, ACPI \_SB_.PC00.I2C5.TPD0, power resource PXTC)
- GPU: Intel Panther Lake 0000:00:02.0 [8086:b090] (xe)
- Unaffected sibling bus: 0000:00:19.0 [8086:e450] (i2c_designware.2 ->
i2c-WCOM5435:00 Wacom touchscreen) kept working throughout the hang.

Details & Logs
--------------

1) Boot probe warning (reproduces on every boot):
hid-multitouch 0018:2C2F:0035.0002: Returned feature report did not
match the request

2) Back-to-back HIDIOCSFEATURE / HIDIOCGFEATURE causes lost arbitration (-121):
Sending closely spaced HID feature report requests (vendor report ID 3) to
/dev/hidraw1 reliably triggers:

kernel: i2c_designware i2c_designware.3: i2c_dw_handle_tx_abort: lost
arbitration
kernel: i2c_hid_acpi i2c-SNSL0035:00: failed to get a report from device: -121

Spacing requests by >= 100ms avoids this error.

3) Permanent "controller timed out" lockup:
During normal desktop use (7 seconds after opening GNOME Display Settings to
toggle VRR on eDP-1, with no xe/drm/pci/acpi errors logged beforehand),
i2c_designware.3 entered a permanent timeout state:

Dec 05 23:19:17 x kernel: i2c_designware i2c_designware.3: controller timed out
Dec 05 23:19:18 x kernel: i2c_designware i2c_designware.3: controller timed out
... (repeats every ~1s whenever touchpad GPIO IRQ fires or hidraw is
accessed) ...
Dec 05 23:20:12 x kernel: i2c_hid_acpi i2c-SNSL0035:00: failed to set
a report to device: -110

Both touch input and haptic TrackPoint buttons stopped responding completely.
The PS/2 TrackPoint and Wacom touchscreen on i2c_designware.2 kept working.

4) Unbinding i2c_designware.3 hangs in R+ at 100% CPU and deadlocks reboot:
Attempting recovery via sysfs:
echo "i2c-SNSL0035:00" > /sys/bus/i2c/drivers/i2c_hid_acpi/unbind
echo "i2c_designware.3" > /sys/bus/platform/drivers/i2c_designware/unbind

i2c_hid_acpi unbind finished after logging:
i2c_hid_acpi i2c-SNSL0035:00: failed to change power setting.

Then i2c_designware.3 unbind logged one last "controller timed out" and hung
permanently in kernel space (R+, 2m41.8s CPU over 2m49.2s wall clock time):

Dec 05 23:23:49 x systemd[1]: session-c146.scope: Killing process
1851366 (bash) with signal SIGKILL.
Dec 05 23:24:34 x systemd[1]: session-c146.scope: Still around after
SIGKILL. Ignoring.
Dec 05 23:24:34 x systemd[1]: session-c146.scope: Consumed 2min
41.847s CPU time over 2m49.250s wall clock time
Dec 05 23:24:34 x umount[1855007]: umount: /home: target is busy.
Dec 05 23:24:36 x systemd-shutdown[1]: Syncing filesystems and block devices.
Dec 05 23:24:36 x systemd-journald[914]: Journal stopped

After Journal stopped, the machine hung permanently during reboot and
required holding the power button (hardware watchdog timeout was 10min).
A cold reboot restored the touchpad cleanly.

Happy to provide acpidump, full dmesg, HID report descriptors, or test patches.

Best regards,
Matti Paksula
