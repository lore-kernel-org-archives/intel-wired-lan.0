Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B76606A683
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=L0TyJb1w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7DXiza9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 38D34809A7;
	Sat,  2 Jan 2027 14:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bdJddfnbRm2Z; Sat,  2 Jan 2027 14:12:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 83589808AE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899127;
	b=CSUfnRf6uHkRVaIK/+kYKMX3CYs0T46L5usEwWb4NnN/8TX5BA5+q0GCQuB3ROnmJhaC
	 vC+Jy+xEJos5hmC9zzxkJz2O78CHQvbRZbHjyitXbgJwAjU9aTgrxTb5St3YLCNohub4F
	 QTqAAdboeHtPbsOsU/DZRMRKeX6qqeoMxFOKdnQ0v+hi5nj66nZkkTZuBfWDQHGqFa57z
	 FiiyzDEU21D0UHwazdRiBxL+G+ebn/K96LQnBUOMmrmIX19QOd/UmUuBsiuTk4HZY0pP7
	 tww0CgjgiK139O1YqN5gcna84z5ZqsRVL12vwZRFPWeHuaexXvxsgS95aU6fzt3GyjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899127;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8d++N/qtmZGIAf3Vl4Rp0A5y1p0V/pLAHj/AuzEKVuk=;
	b=i7/pj2pNwW4L1j1GqrvdClkf0AiGAu/7GxI9dQD43xS5eevJ9PKq4XXOCRqtE2Gsx6Pg
	 WA8arOyIpqqUuxxxVzZPdOPkYMMKvH1aLrXKQQXSOfYTmTv3ifTfGhTRtetx+qSa/Q/ri
	 BppQWB15FZrjoUrdpCbU2zzRN9cG4LWLBbbDC2dE9p5uyYkSlq7+NUC92onaCsgX0H5YC
	 fGQlokOQsaeaQE6RfpkOsXXlZAH/VTr9sG1yvY0fUxwot4FmtW2+9CKeydoCdYimmrFhg
	 p0coI1MVQ58Uwya131WCb2lb7LX+zfTJC8xIkn+rDAzuA1qsWuy9cQiFWpHOQX1g6ow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899127;
	bh=8d++N/qtmZGIAf3Vl4Rp0A5y1p0V/pLAHj/AuzEKVuk=;
	h=From:Date:Subject:To:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=L0TyJb1wUIyj9qc8Gn7AySu8iYjYzQO3Dveqy5L7jROvjot7APZxyd0Ev692yJAgp
	 yc4P/sCK5LrP9T/u3GX3yIQX/tW1NyGCu19gY7uglPj/VSEXEc4chfz/bZ0s0VWEk4
	 ww7K609puLtcTgLcjI/NV9vZCjD87vEG2dORE6MqNZAWHhJOs7a3anH/CC/cqZFqYx
	 A0IoaKf54O+5SbemAClK8te4HaYYae9K3xYHQSLJf8fG5L4bJMhE/i9+9BxirbU3LH
	 u+XvzwzB044buJFypEoiHAuxrFtGrHJ83NC1IYzzTzCZlQ3ud4ERjHYuiiipy0aeKP
	 QPoj1/hGQPciA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 83589808AE;
	Sat,  2 Jan 2027 14:12:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DFF7D2
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:39:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1F2BF40693
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:39:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6kV7VxIUYW8u for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 03:39:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org F096740692
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12d; helo=mail-yx1-xb12d.google.com;
 envelope-from=foureight84@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=g7DXiza9
Received: from mail-yx1-xb12d.google.com (mail-yx1-xb12d.google.com
 [IPv6:2607:f8b0:4864:20::b12d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F096740692
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:39:31 +0000 (UTC)
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-6825419e42fso4060676d50.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 01 Jan 2027 19:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798861170; x=1799465970; darn=lists.osuosl.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8d++N/qtmZGIAf3Vl4Rp0A5y1p0V/pLAHj/AuzEKVuk=;
 b=g7DXiza9x57KRcZA4a4yQnsuw6iwA9IOuzn7CQ5GcZwnELKmKNJUqqfpO6DykyEfpI
 /fbetLwSLZTb3Fzx+gpBkIml6r5hj/p4HnGFwO/9bpUSs8Mdlte4iJr4gj7CnEXv4Egy
 QlQ7HuXoSkhKIsXYT51i6Ik+Kr8YN62U8HZ3ib6XBsP8oB39wdMAU8mL37x97yqSTqsp
 6H2nlv0LX0xBcnnqsxkrdRA/J4zxahDb9cXb335oRWcLgkWNDmVDYSdhj0h3FUCuYcqw
 +1dJcKFjOYPyAl8XgKcAPQkWvKi24u3aBssD038mbC4ZZZBs8j6F5CcXwJIVclYvMqpL
 P7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798861170; x=1799465970;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8d++N/qtmZGIAf3Vl4Rp0A5y1p0V/pLAHj/AuzEKVuk=;
 b=ExX+VmHALlN+fzViclwgXWWdDZIyueg5OLQrvtgH/MF3jjGqXt+/9bmW8lDf7/2ufZ
 jzI8MZwmIUeNfOTpOIy2dnvlU/jHZLD24tXIZ2aUFyyZQSktLishYMbelTgKf0Zkt0SB
 VrI+lC9kXPLXttwQpQG4VmWPTqgAckSVtGUFYCQBprOUtwdSFOiAAJs+LImL9Jw+FXP8
 SZLVkDInWqe01QPqBL3nX8ZW1Xlyg5fwpUqdv4s0SNn591NV6WneMmcPxl8EBC9C4Wcj
 32WnzV+HSpxktSyFTvqv7twZlexBx+S8igQtMt3pF5ivf7qDln8GqnPUVn/ndptLcCom
 Bl4A==
X-Gm-Message-State: AB4q+uEL27yVRm8m3iodBkDndUuW16a7U1TIdjHymZPrqIYxEY/xWURD
 0V1sCU3+R0vxlDWoPA+r418DbtA0p4ZQ9k3WpsvlJ22ysSop7GYPfD343I6+0Ec2UM3RgRUGnOB
 HDChpTM0CTGqbl9yzlUj8tGOqPiNMq0OXAz51F38=
X-Gm-Gg: AZFdTZdOFPjFjQ96kspPwco7aNLQKOcqYt656v575FzqOeZ7vGjhQhida9+rSWOds5P
 3HijnQ2z3nCwAg/4YpVaeCIzPNJy+xQ2GBhkuduoktme7LNwFT7a++XkClFBhUK4v45G/2b6xlQ
 R3OOQZp/0O2y0H1O3MlC3zYRWYgOglIKhPsYNLbFFM5JgPG++DH50u6/ZVB3G/yizGlcBHLFmdY
 3M0ulAhyIzGy01xpdOpJ/yhMMwm7xmT6pAsAbDT/rBL4wacLxDylclcTkfYGg4pKQpKTwZ6kCwp
 e0qGXVuXjgxbEjuTw3CQZRCQAZyWirZv3R6V6QZeHs2HBsRL4bEXnrYxn6Hsu8CRxiAh7T8h8tD
 pBrTLO7K9Ah4OkaL6TCDmSMxd1aIlBDRorpSy7JrtVixHr4eLgxn94ET+vYLGKey+dTYHa2EmUr
 ItGUqDY2H2EE1vH5/ya5lMakwMsoEUZjKGOYPAIPng2z9PV7AFpVteyzpnOmEkk9SGMHMG2r3w5
 aJt
X-Received: by 2002:a05:690e:4316:20b0:67e:9e45:94ed with SMTP id
 956f58d0204a3-6820eb2f897mr6182524d50.25.1798861170117; Fri, 01 Jan 2027
 19:39:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Khoa Truong <foureight84@gmail.com>
Date: Fri, 1 Jan 2027 19:39:19 -0800
X-Gm-Features: Aa3M54q-u0INg1rSHjc6J2zeZRh1-COIIhqAzhxCH4-05KyBJwjgB5VMmTeJd4o
Message-ID: <CACh_WdzYSZGBvQmCVY1z1z5s0NDdCZ+fMSxqspmvVFj3B+=zuA@mail.gmail.com>
Subject: [PATCH iwl-net v2] igb: avoid MAS swap loop with SGMII copper SFPs
To: intel-wired-lan@lists.osuosl.org
Content-Type: multipart/mixed; boundary="0000000000000bc5bb06640e016c"
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000000bc5bb06640e016c
Content-Type: text/plain; charset="UTF-8"

Hi,

Following up on my earlier report with a v2 patch addressing the
automated review feedback from sashiko-bot on intel-wired-lan:

Original report:
https://lore.kernel.org/netdev/CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com/T/#u
Sashiko review:
https://lists.osuosl.org/pipermail/intel-wired-lan/Week-of-Mon-20261228/060330.html

On a Cisco ENCS 5400 with an I350 (8086:1522) and Media Auto Sense
enabled, booting with an SGMII 1000BASE-T copper SFP (FS SFP-GB-GE-T)
leaves the port stuck resetting in a loop and never linking. The
driver reports e1000_media_type_copper with sgmii_active set, so
igb_check_swap_media() mistakes it for the internal copper PHY and
swaps back to SerDes repeatedly, igb_enable_mas() treats it as
internal copper when SERDESD is clear, and igb_watchdog_task() forces
link down while MAS is enabled. (This started on the I350 with
fb2308ba16bf, which enabled MAS on that part.)

The attached patch adds an igb_is_internal_copper() helper (media_type
== e1000_media_type_copper && !sgmii_active) so SGMII PHYs and copper
SFPs are treated as the alternate (SerDes-side) media:
- igb_check_swap_media(): routes !igb_is_internal_copper() through the
existing SerDes-to-copper wait/swap path (using fallthrough; and
~E1000_CTRL_EXT_LINK_MODE_MASK) and resets copper_tries when SERDESD
is set.
- igb_enable_mas(): only enables SerDes media detect for internal copper.
- igb_reset(): clears copper_tries so resets (including igb_down() and
media_changed resets) don't leave a stale count.
- igb_watchdog_task(): only forces link down for internal copper,
clears copper_tries on carrier-up, and guards pm_schedule_suspend()
with !adapter->copper_tries in both link-down branches.
- igb_runtime_idle(): skips pm_schedule_suspend() while the port is up
with MAS enabled on non-internal-copper media and copper_tries is
non-zero or SERDESD is clear, preventing a 5s runtime suspend before
the 8s failover completes.
- Uses READ_ONCE()/WRITE_ONCE() on copper_tries across watchdog/reset
and runtime_idle.

Changes from v1:
- Replaced module_plugged with sgmii_active via
igb_is_internal_copper() in igb_check_swap_media(), igb_enable_mas(),
igb_watchdog_task(), and igb_runtime_idle().
- Routed SGMII copper SFPs through the SerDes-to-copper swap path
instead of the internal-copper-to-SerDes branch, cleared copper_tries
when SERDESD is set, and used ~E1000_CTRL_EXT_LINK_MODE_MASK.
- Guarded pm_schedule_suspend() in both igb_watchdog_task() and
igb_runtime_idle() while waiting on copper_tries / SERDESD.
- Reset copper_tries in igb_reset() and used READ_ONCE()/WRITE_ONCE().
- Generated against mainline igb_main.c and added Fixes: and
Signed-off-by: trailers. (Remove Signed-off-by if you prefer not to
sign off yet.)

Fixes: 56cec249167b ("igb: Add new feature Media Auto Sense for 82580
devices only")
Signed-off-by: Khoa Truong <foureight84@gmail.com>

Notes on testing:
- v1 was tested on 7.0.14-15-pve on my ENCS 5412 with FS SFP-GB-GE-T
(cold boot, driver reloads, RJ45 fallback on unplug, fiber SFP, 20,500
pings with no loss).
- v2 applies cleanly with zero fuzz (-p1 -F0) to both mainline
igb_main.c and v7.0.14, but has NOT yet been compiled or re-tested on
hardware.

I used AI tools to help trace the code, address the review findings,
and draft this patch and message. I still have the hardware and can
test changes or feedback.

Thanks,
Khoa

--0000000000000bc5bb06640e016c
Content-Type: application/octet-stream; name="igb-copper-sfp-v2.patch"
Content-Disposition: attachment; filename="igb-copper-sfp-v2.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mydvhams0>
X-Attachment-Id: f_mydvhams0

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYi9pZ2JfbWFpbi5jIGIv
ZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdiL2lnYl9tYWluLmMKLS0tIGEvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvaWdiL2lnYl9tYWluLmMKKysrIGIvZHJpdmVycy9uZXQvZXRoZXJu
ZXQvaW50ZWwvaWdiL2lnYl9tYWluLmMKQEAgLTIwMzEsNiArMjAzMSwxMiBAQCBzdGF0aWMgdm9p
ZCBpZ2JfcG93ZXJfZG93bl9saW5rKHN0cnVjdCBpZ2JfYWRhcHRlciAqYWRhcHRlcikKIAkJaWdi
X3NodXRkb3duX3NlcmRlc19saW5rXzgyNTc1KCZhZGFwdGVyLT5odyk7CiB9CiAKK3N0YXRpYyBi
b29sIGlnYl9pc19pbnRlcm5hbF9jb3BwZXIoY29uc3Qgc3RydWN0IGUxMDAwX2h3ICpodykKK3sK
KwlyZXR1cm4gaHctPnBoeS5tZWRpYV90eXBlID09IGUxMDAwX21lZGlhX3R5cGVfY29wcGVyICYm
CisJICAgICAgICFody0+ZGV2X3NwZWMuXzgyNTc1LnNnbWlpX2FjdGl2ZTsKK30KKwogLyoqCiAg
KiBpZ2JfY2hlY2tfc3dhcF9tZWRpYSAtICBEZXRlY3QgYW5kIHN3aXRjaCBmdW5jdGlvbiBmb3Ig
TWVkaWEgQXV0byBTZW5zZQogICogQGFkYXB0ZXI6IGFkZHJlc3Mgb2YgdGhlIGJvYXJkIHByaXZh
dGUgc3RydWN0dXJlCkBAIC0yMDM4LDI5ICsyMDQ0LDM5IEBAIHN0YXRpYyB2b2lkIGlnYl9wb3dl
cl9kb3duX2xpbmsoc3RydWN0IGlnYl9hZGFwdGVyICphZGFwdGVyKQogc3RhdGljIHZvaWQgaWdi
X2NoZWNrX3N3YXBfbWVkaWEoc3RydWN0IGlnYl9hZGFwdGVyICphZGFwdGVyKQogewogCXN0cnVj
dCBlMTAwMF9odyAqaHcgPSAmYWRhcHRlci0+aHc7Ci0JdTMyIGN0cmxfZXh0LCBjb25uc3c7CisJ
Ym9vbCBpc19pbnRlcm5hbF9jb3BwZXI7CiAJYm9vbCBzd2FwX25vdyA9IGZhbHNlOworCXUzMiBj
dHJsX2V4dCwgY29ubnN3OwogCiAJY3RybF9leHQgPSByZDMyKEUxMDAwX0NUUkxfRVhUKTsKIAlj
b25uc3cgPSByZDMyKEUxMDAwX0NPTk5TVyk7CiAKKwkvKiBBbiBTR01JSSBjb3BwZXIgU0ZQIHJl
cG9ydHMgZTEwMDBfbWVkaWFfdHlwZV9jb3BwZXIsIGJ1dCBpdCBzaXRzCisJICogb24gdGhlIFNl
ckRlcyBzaWRlIG9mIHRoZSBwb3J0LCBzbyBpdCBpcyBhbHJlYWR5IHRoZSBhbHRlcm5hdGUKKwkg
KiBtZWRpYS4gVHJlYXQgaXQgbGlrZSBmaWJlci9zZXJkZXMgc28gd2Ugd2FpdCBmb3IgY29wcGVy
X3RyaWVzCisJICogYmVmb3JlIHN3YXBwaW5nIGJhY2sgdG8gdGhlIGludGVybmFsIGNvcHBlciBQ
SFkgaW5zdGVhZCBvZiBsb29waW5nCisJICogaW4gdGhlIGNvcHBlci10by1zZXJkZXMgcGF0aC4K
KwkgKi8KKwlpc19pbnRlcm5hbF9jb3BwZXIgPSBpZ2JfaXNfaW50ZXJuYWxfY29wcGVyKGh3KTsK
KwogCS8qIG5lZWQgdG8gbGl2ZSBzd2FwIGlmIGN1cnJlbnQgbWVkaWEgaXMgY29wcGVyIGFuZCB3
ZSBoYXZlIGZpYmVyL3NlcmRlcwogCSAqIHRvIGdvIHRvLgogCSAqLwogCi0JaWYgKChody0+cGh5
Lm1lZGlhX3R5cGUgPT0gZTEwMDBfbWVkaWFfdHlwZV9jb3BwZXIpICYmCisJaWYgKGlzX2ludGVy
bmFsX2NvcHBlciAmJgogCSAgICAoIShjb25uc3cgJiBFMTAwMF9DT05OU1dfQVVUT1NFTlNFX0VO
KSkpIHsKIAkJc3dhcF9ub3cgPSB0cnVlOwotCX0gZWxzZSBpZiAoKGh3LT5waHkubWVkaWFfdHlw
ZSAhPSBlMTAwMF9tZWRpYV90eXBlX2NvcHBlcikgJiYKKwl9IGVsc2UgaWYgKCFpc19pbnRlcm5h
bF9jb3BwZXIgJiYKIAkJICAgIShjb25uc3cgJiBFMTAwMF9DT05OU1dfU0VSREVTRCkpIHsKIAkJ
LyogY29wcGVyIHNpZ25hbCB0YWtlcyB0aW1lIHRvIGFwcGVhciAqLwogCQlpZiAoYWRhcHRlci0+
Y29wcGVyX3RyaWVzIDwgNCkgewotCQkJYWRhcHRlci0+Y29wcGVyX3RyaWVzKys7CisJCQlXUklU
RV9PTkNFKGFkYXB0ZXItPmNvcHBlcl90cmllcywKKwkJCQkgICBhZGFwdGVyLT5jb3BwZXJfdHJp
ZXMgKyAxKTsKIAkJCWNvbm5zdyB8PSBFMTAwMF9DT05OU1dfQVVUT1NFTlNFX0NPTkY7CiAJCQl3
cjMyKEUxMDAwX0NPTk5TVywgY29ubnN3KTsKIAkJCXJldHVybjsKIAkJfSBlbHNlIHsKLQkJCWFk
YXB0ZXItPmNvcHBlcl90cmllcyA9IDA7CisJCQlXUklURV9PTkNFKGFkYXB0ZXItPmNvcHBlcl90
cmllcywgMCk7CiAJCQlpZiAoKGNvbm5zdyAmIEUxMDAwX0NPTk5TV19QSFlTRCkgJiYKIAkJCSAg
ICAoIShjb25uc3cgJiBFMTAwMF9DT05OU1dfUEhZX1BETikpKSB7CiAJCQkJc3dhcF9ub3cgPSB0
cnVlOwpAQCAtMjA2OCw2ICsyMDg0LDggQEAgc3RhdGljIHZvaWQgaWdiX2NoZWNrX3N3YXBfbWVk
aWEoc3RydWN0IGlnYl9hZGFwdGVyICphZGFwdGVyKQogCQkJCXdyMzIoRTEwMDBfQ09OTlNXLCBj
b25uc3cpOwogCQkJfQogCQl9CisJfSBlbHNlIGlmICghaXNfaW50ZXJuYWxfY29wcGVyKSB7CisJ
CVdSSVRFX09OQ0UoYWRhcHRlci0+Y29wcGVyX3RyaWVzLCAwKTsKIAl9CiAKIAlpZiAoIXN3YXBf
bm93KQpAQCAtMjA3NSwxOSArMjA5MywyMSBAQCBzdGF0aWMgdm9pZCBpZ2JfY2hlY2tfc3dhcF9t
ZWRpYShzdHJ1Y3QgaWdiX2FkYXB0ZXIgKmFkYXB0ZXIpCiAKIAlzd2l0Y2ggKGh3LT5waHkubWVk
aWFfdHlwZSkgewogCWNhc2UgZTEwMDBfbWVkaWFfdHlwZV9jb3BwZXI6Ci0JCW5ldGRldl9pbmZv
KGFkYXB0ZXItPm5ldGRldiwKLQkJCSJNQVM6IGNoYW5naW5nIG1lZGlhIHRvIGZpYmVyL3NlcmRl
c1xuIik7Ci0JCWN0cmxfZXh0IHw9Ci0JCQlFMTAwMF9DVFJMX0VYVF9MSU5LX01PREVfUENJRV9T
RVJERVM7Ci0JCWFkYXB0ZXItPmZsYWdzIHw9IElHQl9GTEFHX01FRElBX1JFU0VUOwotCQlhZGFw
dGVyLT5jb3BwZXJfdHJpZXMgPSAwOwotCQlicmVhazsKKwkJaWYgKGlzX2ludGVybmFsX2NvcHBl
cikgeworCQkJbmV0ZGV2X2luZm8oYWRhcHRlci0+bmV0ZGV2LAorCQkJCSAgICAiTUFTOiBjaGFu
Z2luZyBtZWRpYSB0byBmaWJlci9zZXJkZXNcbiIpOworCQkJY3RybF9leHQgfD0KKwkJCQlFMTAw
MF9DVFJMX0VYVF9MSU5LX01PREVfUENJRV9TRVJERVM7CisJCQlhZGFwdGVyLT5mbGFncyB8PSBJ
R0JfRkxBR19NRURJQV9SRVNFVDsKKwkJCVdSSVRFX09OQ0UoYWRhcHRlci0+Y29wcGVyX3RyaWVz
LCAwKTsKKwkJCWJyZWFrOworCQl9CisJCWZhbGx0aHJvdWdoOwogCWNhc2UgZTEwMDBfbWVkaWFf
dHlwZV9pbnRlcm5hbF9zZXJkZXM6CiAJY2FzZSBlMTAwMF9tZWRpYV90eXBlX2ZpYmVyOgogCQlu
ZXRkZXZfaW5mbyhhZGFwdGVyLT5uZXRkZXYsCiAJCQkiTUFTOiBjaGFuZ2luZyBtZWRpYSB0byBj
b3BwZXJcbiIpOwotCQljdHJsX2V4dCAmPQotCQkJfkUxMDAwX0NUUkxfRVhUX0xJTktfTU9ERV9Q
Q0lFX1NFUkRFUzsKKwkJY3RybF9leHQgJj0gfkUxMDAwX0NUUkxfRVhUX0xJTktfTU9ERV9NQVNL
OwogCQlhZGFwdGVyLT5mbGFncyB8PSBJR0JfRkxBR19NRURJQV9SRVNFVDsKIAkJYnJlYWs7CiAJ
ZGVmYXVsdDoKQEAgLTIyNTMsNyArMjI3Myw3IEBAIHN0YXRpYyB2b2lkIGlnYl9lbmFibGVfbWFz
KHN0cnVjdCBpZ2JfYWRhcHRlciAqYWRhcHRlcikKIAl1MzIgY29ubnN3ID0gcmQzMihFMTAwMF9D
T05OU1cpOwogCiAJLyogY29uZmlndXJlIGZvciBTZXJEZXMgbWVkaWEgZGV0ZWN0ICovCi0JaWYg
KChody0+cGh5Lm1lZGlhX3R5cGUgPT0gZTEwMDBfbWVkaWFfdHlwZV9jb3BwZXIpICYmCisJaWYg
KGlnYl9pc19pbnRlcm5hbF9jb3BwZXIoaHcpICYmCiAJICAgICghKGNvbm5zdyAmIEUxMDAwX0NP
Tk5TV19TRVJERVNEKSkpIHsKIAkJY29ubnN3IHw9IEUxMDAwX0NPTk5TV19FTlJHU1JDOwogCQlj
b25uc3cgfD0gRTEwMDBfQ09OTlNXX0FVVE9TRU5TRV9FTjsKQEAgLTIyOTQsNiArMjMxNCw4IEBA
IHZvaWQgaWdiX3Jlc2V0KHN0cnVjdCBpZ2JfYWRhcHRlciAqYWRhcHRlcikKIAlzdHJ1Y3QgZTEw
MDBfZmNfaW5mbyAqZmMgPSAmaHctPmZjOwogCXUzMiBwYmEsIGh3bTsKIAorCVdSSVRFX09OQ0Uo
YWRhcHRlci0+Y29wcGVyX3RyaWVzLCAwKTsKKwogCS8qIFJlcGFydGl0aW9uIFBiYSBmb3IgZ3Jl
YXRlciB0aGFuIDlrIG10dQogCSAqIFRvIHRha2UgZWZmZWN0IENUUkwuUlNUIGlzIHJlcXVpcmVk
LgogCSAqLwpAQCAtNTU4MCw5ICs1NjAyLDExIEBAIHN0YXRpYyB2b2lkIGlnYl93YXRjaGRvZ190
YXNrKHN0cnVjdCB3b3JrX3N0cnVjdCAqd29yaykKIAkJCWxpbmsgPSBmYWxzZTsKIAl9CiAKLQkv
KiBGb3JjZSBsaW5rIGRvd24gaWYgd2UgaGF2ZSBmaWJlciB0byBzd2FwIHRvICovCisJLyogRm9y
Y2UgbGluayBkb3duIGlmIHdlIGhhdmUgZmliZXIgdG8gc3dhcCB0by4gQW4gU0dNSUkgUEhZIG9y
IGNvcHBlcgorCSAqIFNGUCBpcyBhbHJlYWR5IHVzaW5nIHRoYXQgc2lkZSBvZiB0aGUgcG9ydC4K
KwkgKi8KIAlpZiAoYWRhcHRlci0+ZmxhZ3MgJiBJR0JfRkxBR19NQVNfRU5BQkxFKSB7Ci0JCWlm
IChody0+cGh5Lm1lZGlhX3R5cGUgPT0gZTEwMDBfbWVkaWFfdHlwZV9jb3BwZXIpIHsKKwkJaWYg
KGlnYl9pc19pbnRlcm5hbF9jb3BwZXIoaHcpKSB7CiAJCQljb25uc3cgPSByZDMyKEUxMDAwX0NP
Tk5TVyk7CiAJCQlpZiAoIShjb25uc3cgJiBFMTAwMF9DT05OU1dfQVVUT1NFTlNFX0VOKSkKIAkJ
CQlsaW5rID0gMDsKQEAgLTU2MDEsNiArNTYyNSw4IEBAIHN0YXRpYyB2b2lkIGlnYl93YXRjaGRv
Z190YXNrKHN0cnVjdCB3b3JrX3N0cnVjdCAqd29yaykKIAkJaWYgKCFuZXRpZl9jYXJyaWVyX29r
KG5ldGRldikpIHsKIAkJCXUzMiBjdHJsOwogCisJCQlXUklURV9PTkNFKGFkYXB0ZXItPmNvcHBl
cl90cmllcywgMCk7CisKIAkJCWh3LT5tYWMub3BzLmdldF9zcGVlZF9hbmRfZHVwbGV4KGh3LAog
CQkJCQkJCSAmYWRhcHRlci0+bGlua19zcGVlZCwKIAkJCQkJCQkgJmFkYXB0ZXItPmxpbmtfZHVw
bGV4KTsKQEAgLTU3MTAsOCArNTczNiw5IEBAIG5vX3dhaXQ6CiAJCQkJCXJldHVybjsKIAkJCQl9
CiAJCQl9Ci0JCQlwbV9zY2hlZHVsZV9zdXNwZW5kKG5ldGRldi0+ZGV2LnBhcmVudCwKLQkJCQkJ
ICAgIE1TRUNfUEVSX1NFQyAqIDUpOworCQkJaWYgKCFhZGFwdGVyLT5jb3BwZXJfdHJpZXMpCisJ
CQkJcG1fc2NoZWR1bGVfc3VzcGVuZChuZXRkZXYtPmRldi5wYXJlbnQsCisJCQkJCQkgICAgTVNF
Q19QRVJfU0VDICogNSk7CiAKIAkJLyogYWxzbyBjaGVjayBmb3IgYWx0ZXJuYXRlIG1lZGlhIGhl
cmUgKi8KIAkJfSBlbHNlIGlmICghbmV0aWZfY2Fycmllcl9vayhuZXRkZXYpICYmCkBAIC01NzIy
LDYgKzU3NDksOSBAQCBub193YWl0OgogCQkJCS8qIHJldHVybiBpbW1lZGlhdGVseSAqLwogCQkJ
CXJldHVybjsKIAkJCX0KKwkJCWlmICghYWRhcHRlci0+Y29wcGVyX3RyaWVzKQorCQkJCXBtX3Nj
aGVkdWxlX3N1c3BlbmQobmV0ZGV2LT5kZXYucGFyZW50LAorCQkJCQkJICAgIE1TRUNfUEVSX1NF
QyAqIDUpOwogCQl9CiAJfQogCkBAIC05NjU4LDkgKzk2ODgsMTcgQEAgc3RhdGljIGludCBpZ2Jf
cnVudGltZV9pZGxlKHN0cnVjdCBkZXZpY2UgKmRldikKIHsKIAlzdHJ1Y3QgbmV0X2RldmljZSAq
bmV0ZGV2ID0gZGV2X2dldF9kcnZkYXRhKGRldik7CiAJc3RydWN0IGlnYl9hZGFwdGVyICphZGFw
dGVyID0gbmV0ZGV2X3ByaXYobmV0ZGV2KTsKKwlzdHJ1Y3QgZTEwMDBfaHcgKmh3ID0gJmFkYXB0
ZXItPmh3OwogCi0JaWYgKCFpZ2JfaGFzX2xpbmsoYWRhcHRlcikpCisJaWYgKCFpZ2JfaGFzX2xp
bmsoYWRhcHRlcikpIHsKKwkJaWYgKCF0ZXN0X2JpdChfX0lHQl9ET1dOLCAmYWRhcHRlci0+c3Rh
dGUpICYmCisJCSAgICAoYWRhcHRlci0+ZmxhZ3MgJiBJR0JfRkxBR19NQVNfRU5BQkxFKSAmJgor
CQkgICAgIWlnYl9pc19pbnRlcm5hbF9jb3BwZXIoaHcpICYmCisJCSAgICAoUkVBRF9PTkNFKGFk
YXB0ZXItPmNvcHBlcl90cmllcykgfHwKKwkJICAgICAhKHJkMzIoRTEwMDBfQ09OTlNXKSAmIEUx
MDAwX0NPTk5TV19TRVJERVNEKSkpCisJCQlyZXR1cm4gLUVCVVNZOwogCQlwbV9zY2hlZHVsZV9z
dXNwZW5kKGRldiwgTVNFQ19QRVJfU0VDICogNSk7CisJfQogCiAJcmV0dXJuIC1FQlVTWTsKIH0K
--0000000000000bc5bb06640e016c--
