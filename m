Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F584606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0tk58p21;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgfbYe5O
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 30ADB80A56;
	Sat,  2 Jan 2027 14:12:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xQL_fzFeDrCO; Sat,  2 Jan 2027 14:12:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7FFE580A7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899120;
	b=GRokHci/CJMPWERf2dSaY5N/Kb1lH46DnAKc4xN3xeI8AmTH2l5OOdA+YqbyIN63HLd0
	 W20qIJTyD6kbr7FhykRFLlpgEI+lFMCA59eLLQEIjAmTbcOGeHyuUc80WPRgEQZ+0QUnt
	 O834bE8O55CndO+z5rMq/N36IG+L2PRW63/lTYMc4IygW6CPMBZ2fD+7w2SkiHY/5+hQk
	 vc/Kw1nY8Er3BsS6Nb1JJiRXHYKT2hdSRnfiTyGkjRI6x8u5AC+2GM6CuZfVoAR7fctKD
	 FGpH1dm7DDi41zKD90f0WRe1M/FVU2QKslAZqSZxsyTTASTliscSchdG3yGIogOXkiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899120;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
	b=s5OMGVF3WuaJEmtIRllQFLhVaiFXYCxDgEIA2SzkxxPhJ/CXNWV/0TZS9dleZCiHWKhS
	 65sBuDWqbhLN5qZG5RWrkmzZDkeR2aLYkUvY+QdEWLAuHjB7YJxasfrJJ/zJu7LmCW1Zz
	 +eHH5L+dmfDiitZNI0L6HCuwj8U0Pn5dqvSTaa1b0LKkUZ/luID7Bh0KOUy7kPnp3Ov3c
	 vyPq6fyvHEeODPTzYZxUJC785UuTrD/7INp2y3hgQVILSOhYgFnu1Ogz4Z/9yNQb4lMNn
	 xyYgTxxDQlaioo8t9GlLqn9VBjSbg092w9sy/nRFzAlnyJv3iwXvwML7aEPvwEEXRiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899120;
	bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0tk58p21XiMOBr7UtMCHpgu9XmfwRkit0keTfeHGbpMwk0Iw3mGCeIAHw4Ilbif5D
	 fP8NYlu6lRw1uHXpxicLQuVsNaWCEg8ZeQ4QeMZ4EsgWLoNjm+cJeC09BiQMGejIfX
	 WCwyEcNP4I6lvz2rIWBs+GzIGibbqynKAjLrmh+eU6Z+AK/q7/rrY25kBDjwSt4Z82
	 BtipzFOwLKL6+94KqFPhoiV4V+4ihVFOSj4XZ1QoGzoyZp3j8jKYWgt8GKM+3Ydum5
	 tvsVC0tUrslXB3gpmOVo0KAcHluG6chHZrXH+EB0Y8FW14uhrPiIsCedFdPpdE0Hn8
	 qbAFUsXwaz4Sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7FFE580A7B;
	Sat,  2 Jan 2027 14:12:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CCC2D7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 02:10:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3545D6066A
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 02:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0Y0kJqZhpicn for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 02:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4CA4760618
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b131; helo=mail-yx1-xb131.google.com;
 envelope-from=foureight84@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=fgfbYe5O
Received: from mail-yx1-xb131.google.com (mail-yx1-xb131.google.com
 [IPv6:2607:f8b0:4864:20::b131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4CA4760618
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 02:10:38 +0000 (UTC)
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-68253406153so3455278d50.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 18:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798769438; x=1799374238; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
 b=fgfbYe5OD+7YbuIplu8InCQViewvY2lsl0eUQQCSiRr33nJkWIraUbM8BlbQSW0kpK
 vbd9qIhBDdC3Tgm2McvBosG37E4XF7heZxlV+KIqqpABNDEzf/js7cRXIO9lPtkKew5Z
 V3/gUThTKuCbhDD17ioE+z1IacAPqlXBWiimrY8GWEy01Hgdh4RSkof1Majb0vWloS4q
 rG0gGDF9GLb54Xkb2cQay24HvtkcSSZc6Tp0N+hu3vehqCCCyjJYjy0Bdiqzwp6U5WIb
 auI46qumkGD0ZkcSL2FXWRfOFj+YG6g4VbEmEJKThtvcpTqAM+JiVdmjoOr+GMME2M3H
 TzMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798769438; x=1799374238;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
 b=Kk973CRPEc5P904GyMxmlXyllHdtKoPFbcyPABT01AG30T0TUnkezY5WVphjbqA2p0
 jMVqznrrITC66Un/w8hyRTZhOCMkYGE1J5AtfFce9n+shNSJ0fYK4ogAVTgT4wjjXCtW
 8hpsUVgQ2o9qmWvc6s0ewsfQSSGt06ZYO8QAOEpWN0j2ye8BIBhwmSBWgj9zT3kpu15q
 sYP7F5KuJmkBQTGppBsoOcT5SnG9rfVMHP48Rotq34NOozolNZtDvcYAvJLXJYANg4p0
 Vyne/1V4rJIsOs2o//aK+qI0Ty7SfLZkkPABpxPFOlKo819lpNLY/ofK7oL9Nx2wHcZC
 XDJg==
X-Gm-Message-State: AB4q+uEL1rE4y6z4k65lfbTVoSwigvaEgGbMau5vSgurKIGvWP62wfMj
 ImicyuZGmmtunHn+ScMauIuk2uNBNXeRJ8U08VG65+EekFI0wvx5JyZ855UnwpZhtWefiL9OgAo
 RHPhdlahV3HbWlpYq4fjDIQaWABUFtC0lmE/vA9+Xig==
X-Gm-Gg: AZFdTZfbsvb7T+NSz0FBTauH0stK+rqYiNaGd6yptL5r7xIsxhwheLpMBGHbaPACXn/
 N74Hh1crC1Ah/cNTelbjirFUnn3bASmYlSf5rUnvzRunQMEcMkAwvtuZnkjTP0NjAG9lOCIcGqp
 xOJynlKGIALXW447DiN9dfWU7o/jdFrOmzdILDKN5rSDBTOefqbawM7Vt+Q1jD6t0awa72jHaWy
 fTTM9KQBGPJ3QSXxyjg2JxQMw78OpIjMXsvRcUFwht7SE/ZzfwbEFeMorxCmpqQEfvzBtTlnFIp
 VTOIrF7x6YE/5Z6LM+mp6lDJguYdP4/BVlCfB0LZbjGnljv5B9PiiSNq76Bpp/0ZkTP4GdaY5hq
 3hYRmXbf/t66UfQ6bqvWDjJqN+wWkHB3MEVAUzdTlEEjWLyCvKsjCpD54zMKynXRpqcZRHcEK0C
 nGhBYmYr+/k5QY2vnz8anUCTuHxoR/fdIbX374gDNnSGZWwQiJSLJ96f6ZVcmSPDxpybDvNo0UQ
 Ho=
X-Received: by 2002:a05:690e:408b:b0:682:2453:34c5 with SMTP id
 956f58d0204a3-68224533649mr7862711d50.33.1798769437728; Thu, 31 Dec 2026
 18:10:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
In-Reply-To: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
From: Khoa Truong <foureight84@gmail.com>
Date: Thu, 31 Dec 2026 18:10:27 -0800
X-Gm-Features: Aa3M54rokNlxSts77Z1fh61YkaNfA806W-SAjJADI3ZuQWDy7fG9W66avXeivmo
Message-ID: <CACh_Wdx44YFpKtTC-BEXMF39dvUVQ+T93ZwvxxCXUZkmoy1EVQ@mail.gmail.com>
Subject: Re: igb: I350 with MAS never links with a copper SFP, resets in a loop
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A quick update: I can now reproduce this with the stock igb driver, no
reboot is needed. With the copper SFP inserted, unbind and bind the
port in /sys/bus/pci/drivers/igb, then bring it up. It looped and
never linked, 2 out of 2 tries (15 and 17 media changes in 10
seconds). With the patch, the same port and SFP linked in 2.7 seconds.

- Khoa

On Thu, Dec 31, 2026 at 5:53=E2=80=AFPM Khoa Truong <foureight84@gmail.com>=
 wrote:
>
> Hi,
>
> I have a Cisco ENCS 5400 with an I350 (8086:1522). Two of its ports
> have both an RJ45 jack and an SFP cage, and media auto sense (MAS) is
> turned on in the NVM.
>
> If a copper SFP is in the cage during startup, the port never links.
> It resets more than once a second and the log fills up with this:
>
>   igb 0000:02:00.1 nic3: MAS: changing media to fiber/serdes
>   igb 0000:02:00.1 nic3: Reset adapter
>
> It happened on 2 out of 2 cold boots. Setting the link down and up
> doesn't help. Plugging the SFP in again while the system is running
> usually works. The RJ45 jack on the same port stays dead until the SFP
> is removed.
>
> Kernel: 7.0.14-15-pve (Proxmox). The code is the same in mainline.
> SFP: FS SFP-GB-GE-T (1000BASE-T)
>
> You may be able to reproduce it without a reboot: leave the SFP in,
> unbind and bind the port in /sys/bus/pci/drivers/igb, then bring it
> up. One of my early test builds looped that way, but I didn't try it
> with the stock driver.
>
> What I think is going on:
>
> 1. The driver reads the SFP, sees 1000BASE-T, and sets the media type
> to copper with SGMII.
> 2. igb_check_swap_media() sees copper and takes it for the internal
> PHY, so it swaps to fiber/serdes and resets.
> 3. The reset reads the same SFP, sets copper again, and it starts over.
>
> Stopping the swap isn't enough. igb_watchdog_task() also forces the
> link down when the media is copper and MAS is on, so the port stays
> down even when the PHY has a link.
>
> The attached patch skips both for a plugged copper SFP. If the signal
> is gone for a few checks it still swaps, allowing the RJ45 jack to
> work again after the SFP is pulled.
>
> It looks like this started on the I350 with fb2308ba16bf ("igb: Enable
> media autosense for the i350."). That's based on reading the code, I
> didn't bisect it.
>
> Tested on 7.0.14-15-pve:
>
> - Copper SFP: links on 3 of 3 driver reloads and on a cold boot. An
> earlier version, without the copper_tries reset in the watchdog,
> linked on 6 of 6 reloads on the other port. 20,500 pings, no loss.
> - Fiber SFP and RJ45 jack: both still work.
> - Pulling the copper SFP: the RJ45 jack takes over.
>
> Not tested: a mainline build, an 82580, or any other copper SFP.
>
> I used Claude to trace the problem, write the patch and help with this
> report. The tests were run on my own hardware. The patch has no
> sign-off, so please treat it as a starting point.
>
> I still have the hardware and can test other fixes.
>
> Thanks,
> Khoa
