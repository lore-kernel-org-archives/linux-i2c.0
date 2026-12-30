Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658449;
	b=t9yVUj8yCLCEmRw2vMPD7jshYvK3IvV1jdNYVBkKUP3LHQ9FJHBlNK9SljVSJa8oCKJ5
	 /xDgVwlb3rw2Hr0/98Fw7Amr62eliC6okFUopavEXS/gs2MJpTY6SrECySPGW7En2SKvJ
	 8EmN1K+sYPEr82s3GuzdijwvWPJgRal5ao4qsYvx1xzEc6CvijQPtMvx+yI6rsHkOB/RA
	 P6X1v6/OAJv9kw3xvxMoFSTFauFtOWQSIpP8L+r8ZRZ0/YeYoRl3Sr5IJ+CQR2UAwoywg
	 4DQHOFL7wRpawH719NOkP7Ap5exjZe5r4NlZpd4+vJi3T2REhC/i2TxLRR+oGWbuSCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658449;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=nUyZIB7yD9o5wacaogw5tDxss00MeIYybquoxEmdtVo=;
	b=IdllhS4YqFAy9RIp2oyOWdkRBA/I1GsHyWMcyI+0sT4bLiKKRLFhtvwssoV8Wm6B6nH6
	 lsG0IkP1sbCdEdPko0KB+Lk7GcxEl0iUToMVuQJSdJx3e4rVjtoem2nSYrpEutNk9mONv
	 teN+cKynQEM5RPjDkbGDiHZyD2qaB8PTpjKNRsHb/X8AN6YNP3gYPxAlg9TA8LfX1yS3W
	 cOogHPUkrPh724IYPeXamIVs8oXr+IuejqG7o/xqzjrJonfE4ipenVU+iLxSLFjAK7fcF
	 bQ5HUduGikk6fIR98Gqywf0IOtFL4f2fB/S/UYvUo0eu9sf+aIwGvtkFVQySePtryvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C742606A31F
	for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 19:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C742606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5935202d86bso1398238b6e.1
        for <linux-i2c@vger.kernel.org>; Wed, 30 Dec 2026 11:20:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658448; x=1799263248;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUyZIB7yD9o5wacaogw5tDxss00MeIYybquoxEmdtVo=;
        b=zGBPJKvMdrlMl9hEKnV1Bco6F5ChAggvh6MPxfh1SeDJCk3l6kvi5WXHh/2jqMNOuu
         TYcj9Up8/FRKxivpDGjkZOTfNYJaypT18ef07UgAHrAJv5nv4BAWzGJSzKxtudoz4uuQ
         nk6bY/nKR3/jaesFTrIkGzBBuKmykyVa4iOXPVttD15O/Hmx5qPv/1eLdoO3G2H7y9Or
         QJugGPNTdrrBoswBH2BmXGv3EKv89DxJ+5yGFx3bQtoBK9+Qc7ov9Dtr+1FrZdRQmK4X
         EkZ8cDf0UPjaNT66CS5OxscO2UDxzI/dwGOgr9SwVr7CZcm4J5QKd4t7uYb2LDDKRLEK
         Oggw==
X-Forwarded-Encrypted: i=1; AL+hErFQy9bplCofxvRmMPQtRBAio+PLGBofgSnXtupz9js6HxkIqR1mt3uXHmSEyVGyHa1ukKlSk68Lu4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF53sDO6nXt6F0ecX5vi05/QeP6I+oz4AZOy1jm6xqs+bl76/ZJ
	R14uSU6XH3teWno9rHUqsm8tu8sqpDtVJGg0EOFtmrh5m8iHe3DHQWDQUvsgm/nqRpv4/cLGv4o
	dXNF7FJetDuPdpEl8W4iA6DdBZf+SniIWgY1utLNbVYgRM+xLnqsAgetG9D0=
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2e49:b0:594:d8c:9d09 with SMTP id
 5614622812f47-5940d8ca180mr8808125b6e.61.1798658448196; Wed, 30 Dec 2026
 11:20:48 -0800 (PST)
Date: Wed, 30 Dec 2026 11:20:48 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b355990.c414113d.21e78.136c.GAE@google.com>
Subject: [syzbot] [i2c?] KMSAN: kernel-infoleak in i2cdev_ioctl_smbus (2)
From: syzbot <syzbot+182789e06938f059140a@syzkaller.appspotmail.com>
To: andi.shyti@kernel.org, linux-i2c@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c4a6ad67fcaf Merge tag 'perf-tools-for-v7.5-2026-12-21' of..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=145445e9580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=e827de4d0c646b4
dashboard link: https://syzkaller.appspot.com/bug?extid=182789e06938f059140a
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=16ec5f9b580000

AI-generated root cause summary:
In `i2c_smbus_xfer_emulated()` (`drivers/i2c/i2c-core-smbus.c`), the 34-byte
stack receive buffer `msgbuf1` is left uninitialized except for `msgbuf1[0] =
0`. For an emulated `I2C_SMBUS_WORD_DATA` read or `I2C_SMBUS_PROC_CALL`, the
function requests a 2-byte read (3 bytes with PEC) via `__i2c_transfer()` and,
upon receiving `status == nmsgs`, unconditionally composes `data->word =
msgbuf1[0] | (msgbuf1[1] << 8)`. When an `i2c_adapter` driver violates the
`struct i2c_algorithm.xfer` contract by returning `nmsgs` without writing
`msgbuf1[1]` (e.g., a short read in a USB/HID/media I2C adapter such as
`drivers/i2c/busses/i2c-cp2615.c`, though the report does not record which
adapter was active), uninitialized stack byte `msgbuf1[1]` is stored into
`temp.word` and copied to userspace by `i2cdev_ioctl_smbus()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=182789e06938f059140a

AI patch candidate, your feedback is welcome:
i2c: cp2615: validate USB bulk IN response lengths
https://lore.kernel.org/all/8636d404-becb-4064-802c-c2c8b2f43344@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+182789e06938f059140a@syzkaller.appspotmail.com

=====================================================
BUG: KMSAN: kernel-infoleak in instrument_copy_to_user include/linux/instrumented.h:131 [inline]
BUG: KMSAN: kernel-infoleak in _inline_copy_to_user include/linux/uaccess.h:201 [inline]
BUG: KMSAN: kernel-infoleak in _copy_to_user+0xcc/0x120 lib/usercopy.c:24
 instrument_copy_to_user include/linux/instrumented.h:131 [inline]
 _inline_copy_to_user include/linux/uaccess.h:201 [inline]
 _copy_to_user+0xcc/0x120 lib/usercopy.c:24
 copy_to_user include/linux/uaccess.h:230 [inline]
 i2cdev_ioctl_smbus+0x588/0x660 drivers/i2c/i2c-dev.c:383
 compat_i2cdev_ioctl+0x5ce/0xcb0 drivers/i2c/i2c-dev.c:602
 __do_compat_sys_ioctl fs/ioctl.c:702 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:645 [inline]
 __ia32_compat_sys_ioctl+0x7f9/0x1250 fs/ioctl.c:645
 ia32_sys_call+0x2163/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:55
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Uninit was stored to memory at:
 __i2c_sm
 i2c_smbus_xfer_emulated drivers/i2c/i2c-core-smbus.c:505 [inline]
 __i2c_smbus_xfer+0x2690/0x3d20 drivers/i2c/i2c-core-smbus.c:629
 i2c_smbus_xfer+0x2d9/0x480 drivers/i2c/i2c-core-smbus.c:555
 i2cdev_ioctl_smbus+0x4a3/0x660 drivers/i2c/i2c-dev.c:378
 compat_i2cdev_ioctl+0x5ce/0xcb0 drivers/i2c/i2c-dev.c:602
 __do_compat_sys_ioctl fs/ioctl.c:702 [inline]
 __se_compat_sys_ioctl fs/ioctl.c:645 [inline]
 __ia32_compat_sys_ioctl+0x7f9/0x1250 fs/ioctl.c:645
 ia32_sys_call+0x2163/0x38f0 arch/x86/include/generated/asm/syscalls_32.h:55
 do_syscall_32_irqs_on arch/x86/entry/syscall_32.c:79 [inline]
 __do_fast_syscall_32+0x195/0x410 arch/x86/entry/syscall_32.c:286
 do_fast_syscall_32+0x37/0x80 arch/x86/entry/syscall_32.c:311
 do_SYSENTER_32+0x1f/0x30 arch/x86/entry/syscall_32.c:349
 entry_SYSENTER_compat_after_hwframe+0x84/0x8e

Local variable msgbuf1.i created at:
 i2c_smbus_xfer_emulated drivers/i2c/i2c-core-smbus.c:343 [inline]
 __i2c_smbus_xfer+0x993/0x3d20 drivers/i2c/i2c-core-smbus.c:629
 i2c_smbus_xfer+0x2d9/0x480 drivers/i2c/i2c-core-smbus.c:555

Byte 1 of 2 is uninitialized
Memory access of size 2 starts at ffff8881319f3c4e
Data copied to user address 00000000ff8fadfe

CPU: 1 UID: 0 PID: 6131 Comm: syz-executor308 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
