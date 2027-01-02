Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE260606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 12:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Fq+wHOgk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtdSdOsb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93A1D605F1;
	Sat,  2 Jan 2027 12:05:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OFI9SnwITwMh; Sat,  2 Jan 2027 12:05:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C803A605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798891503;
	b=fUYsOT9R5m5btnw8tdh+iKUfPXuWHqJkCnOgr5mXI7BWAY4sRtohvWniDMsKEv8odO/r
	 ocZ64l/m47jNWfHx2tPXZcFYQeeigCB9NiUY6KCiGvowi0f+k+rzBh8fTtnjDNepRaFRY
	 kvmXnmos/IYqOlRRNnTesvmjyoWrLVQVoYS/2TcVZMGuXvfqODr6a8oA3GyLmr7ePD4ik
	 j59zar6t/4AAccLdsoRXv7xBqzmjs9+3eWxCemNvyREnZWWH37dpR2iK2chyGb38xYhdM
	 JYfEr8LDYKzkTE4XeChzuEi3ho9c2GTC1Wj80aueu8DeqaMvy+PxFJWUjpp5wU36nEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=slhjsaPbnaStpetqBavLSWf6uGCYt+F1JMbseHjw78o=;
	b=iyXQmgEq194AQTMfmYjc5EpUfcfCXOc+Sm0igwU4k8v2BbQmD6X+adXYQrDBldTCtkCr
	 WXmgUFJgDWoD2aDiqElNKyQ/M2pQIRpDM3NJkyxd7NBNU+sviOGtprEkwVEo6IRGNZ28p
	 BqtGdi0rCEOzXU4raZCXxaqB2eHfJUMioWTSCfGIbEaroXaRrit/qt5O9R9gMHgtY9Gli
	 XzYMca6Es0Tz8pc1zGcEtk+sutmlYXwAHKzJlMQSD/tK0BmBybyfFhiwpyBAeyp0U4aM7
	 h4nPi2DrcBo0TmQ0PbJdtf2At0P2X/TWdkibQ/btsT1eDmxUyeFTQY51qZcY8BpH+bw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtdSdOsb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798891503;
	bh=slhjsaPbnaStpetqBavLSWf6uGCYt+F1JMbseHjw78o=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=Fq+wHOgkzk0GhDyP2nIDbn1lEpHN2rNogZ2B7AusimtLuan9Wo4+DmyWGu+H0hXGt
	 gzWVYczpIHfJJ30jIMJRaS5N7x/yufb1kIvQz+ODi6lF/VlhV6rY2quiMXY5A7Eaj3
	 rUxiOddc7ZAqbLkM+g78yLtN/OsDYQvbmrIfvwLBPKiXq4SbBE+SehSS7fuhjFztBC
	 CD1NOH4+/fqT6LQ6N/8wHgSTsVtKan6jcesXbVd62RnxqJDYf3QD0mKC+Zv11Vd6uX
	 BrcT3tJG/SM225Qb8psQ7cn4U61NEbskBb3H4CFfDNCGn+xq5yS7ALc/vgLvYMYTy7
	 wrlSTA6tpZQQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C803A605F8;
	Sat,  2 Jan 2027 12:05:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8972C3D9
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:05:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7B4E3605F8
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tlLeFtrLL7iQ for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 12:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 90CC3605F1
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=YtdSdOsb
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90CC3605F1
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:04:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0798560605;
 Sat,  2 Jan 2027 12:04:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FDE01F000C4;
 Sat,  2 Jan 2027 12:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798891498;
 bh=slhjsaPbnaStpetqBavLSWf6uGCYt+F1JMbseHjw78o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YtdSdOsbMml9ZKtDl85tWCArTG0Y1DDuRNMX0ZPw72TIWEdxIrgq3EDuMFFihpckh
 VGy8Dt5cKGlADpfN9W3m5UlcxDdhwU+rppVnN+uXn2K+wYldtDoIwuZUUY7sm99GKI
 x46zmW2FndiwNoGUYWj2KFjnd7J+6B4/kiBMq6OUayHjHeYB7LTC1FWY4JRzKkP+No
 Lbh+UmV/ZGvmPcWIq1uE8Xz//NIzlteDhhg6q7ymDFKGHKOwXMY7ELM9r8k5h3F11R
 Bys9gI15J3S7eCEQmK+OBPfFCk/siq00bWkk/pl3fXnh9BsHBcBF5BlYiAoYxsM7B0
 +qOv4cPGFzvgQ==
Message-ID: <sashiko-outbox-295392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 2/2] igb: set the clock frequency again after a
 reset
To: "Nick Hainke" <nick.hainke@posteo.de>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20270101120406.77840-3-nick.hainke@posteo.de>
References: <20270101120406.77840-1-nick.hainke@posteo.de>
 <20270101120406.77840-3-nick.hainke@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 12:04:58 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igb: incorrect Fixes trailer commit for igb_ptp_reset()
  frequency restore
--

commit be03aededc14ed29bc46404812de710bb1713d97
Author: Nick Hainke <nick.hainke@posteo.de>

> igb: set the clock frequency again after a reset
>
> A reset of the adapter clears the frequency adjustment of the clock,
> and igb_ptp_reset() does not write it again. The clock then runs at its
> nominal rate, while the PTP core still reports the adjustment it was
> given last.
>
> Remember the value of the last adjfine call and write it again in
> igb_ptp_reset(). The adjfine callbacks now store and write the value
> under tmreg_lock, which igb_ptp_reset() holds, so that a new value from
> user space is not lost to a reset that runs at the same time.
>
> On an i210 with an adjustment of 100000 ppb the clock ran 99605 ppb
> fast against CLOCK_MONOTONIC_RAW before an MTU change and 352 ppb slow
> after it, and phc_ctl still showed 100000 ppb. With both patches, on a
> kernel without debug options, the rate after a reset was within 200 ppb
> of the rate before it, over 30 MTU changes, three down/up cycles and
> three runtime resumes.
>
> An AI coding assistant (Claude) helped to find the cause and to write
> the patch.
>
> Fixes: e57b8bdb4833 ("igb: Add 1588 support to I210/I211.")
> Signed-off-by: Nick Hainke <nick.hainke@posteo.de>

[Severity: Low]
Should the Fixes tag point to 1f6e8178d685 ("igb: Prevent dropped Tx
timestamps via work items and interrupts.") instead?

The cited commit e57b8bdb4833 ("igb: Add 1588 support to I210/I211.") only
added i210/i211 SYSTIM helpers and did not touch E1000_TIMINCA handling in
igb_ptp_reset().

Commit 1f6e8178d685 ("igb: Prevent dropped Tx timestamps via work items and
interrupts.") introduced igb_ptp_reset() with the hardcoded nominal
E1000_TIMINCA write for 82576 and without restoring E1000_TIMINCA on the
other chips:

  Fixes: 1f6e8178d685 ("igb: Prevent dropped Tx timestamps via work items a=
nd interrupts.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101120406.7784=
0-1-nick.hainke@posteo.de?part=3D2
