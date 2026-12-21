Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72D6606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 14:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sAxJjuYD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MneGrYyt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A699605D2;
	Mon, 21 Dec 2026 14:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9tGKWtmmvPQf; Mon, 21 Dec 2026 14:02:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E769B605E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797861774;
	b=GB2aOCmfbw0oWonrqTC3EbKLQzx7fGSL2kuuoF/79VHqVRh0u1qXAL1VhU8hJcjxSdRs
	 PANvZ0aCIV4ijwj+iK99hvayJs8vnoTpUfDAQhzElWr6f7tar1bzc4oAZ8YG4tp8xkgjY
	 6nc1417KGNRhwX/wfk+AbJoOru53MTDWaTKYZ8qTn6jfWDPGBOVu9wMleeWvSs4VVH1eW
	 YTNJZmGecwxwlagq1mUMvjgO7AqORz0yq6zt8cbberpDOO2XVh6ZsT8/HChIvVDkJgsMO
	 RYxSElco7c/I5xKqYqr+ghOFnIpSPaxVMu19C24gnOWefSzcRvLPlQxycpKKZ+SCUjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797861774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
	b=aAtMsSWfV7vyvucQ0ZeGJUebf4Q++8LgDbXmKMeEWn4ip6V6oKzSXoZriljnreNiT9Ps
	 kTLZGg7W5YWwmOAti2Cj4lo7E6fqirXNf9qpCwWQz7gW1ouI4m4d1oGqV/N3o8T9mFGil
	 fF44JrIZZLxp/YFDDLh1126IP5HUzeeJJ+GSQ43y4+xX21E+nngERPVNTONstst4yKU8W
	 qB9uQbNhcDt13VQLcr3ao7WkgNk/VqedhiImaSyaEByhuH9AKH513EYTJgojEoQ1R/kBA
	 qx0XDIs1fM2IqGfZbyJzTyNAvmq3B58fOh/DzCX44hgUPNiPSBwTFMQFUI4ejk5x0pg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MneGrYyt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797861774;
	bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sAxJjuYDgLSrhbVI04Xkj8sBt7aRY4+QUYAgwreO5c7ow9slby5hrQPnydg+ZJQTN
	 CMvQ+YnhFB6YC5Q6JNzxpWAKIe0UNjwbfb99exoPdL3UZ1Hxb2V4AE91u7oStaYO9O
	 uJ8ngPqVNEvA09eXEYFM5Ks/xIXfBWRB35N41FIv7cQuhFYX06o7CuyOnNwEEDlZkn
	 j+4yLhq9yw85HdeQ7OJeAHvzsoUd7Pqht6dnjbx5d3brIbfLz9whhKwb3fzf/++D4A
	 Yux7215lXWtMH9dg7+M5KDuFqNQbkGWvBd1ZFtvgUVuMF5OK6ibqzRgn1xpgvoz7Nr
	 E4E6PhYuQrrIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E769B605E5;
	Mon, 21 Dec 2026 14:02:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 26701105
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0C28C60613
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IOjIFQA1ODjS for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 03:08:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3FF3B605FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1133; helo=mail-yw1-x1133.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MneGrYyt
Received: from mail-yw1-x1133.google.com (mail-yw1-x1133.google.com
 [IPv6:2607:f8b0:4864:20::1133])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3FF3B605FD
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 03:08:37 +0000 (UTC)
Received: by mail-yw1-x1133.google.com with SMTP id
 00721157ae682-8b8f73b7093so6581697b3.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 19:08:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822517; x=1798427317; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
 b=MneGrYytHabNFvf2nl2DczZZNZau9wQjpFXDDdG8QBwnPPMN4DPzJjITzwMhknj9Vy
 aIo785I2knO+hUn5rM0sgA0dexaV8kNImIM+EtY9GrZflTJ4I2XA+C8pG2k828GWr2cj
 D3wGsFPA4iOVh0JrbgqUAi2d/Y0uaOI5zQR0EhUSm75xxcSe3M5c+ttVc7EbJairo57y
 YSuUtEISjhLekWsVb9Cb+Sbzcn/vfus11N1MNN5lCiiF1JqNgTLVoHFfvkHN/LMpskym
 1ZSA9PhLYCDN1N3QshpEqPrC8TQj8YvvYpSEMCuxDhowR8okLY4umjwPE9i1DySSQ+/X
 Kdgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822517; x=1798427317;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QRe6oHiiFCxgp8l93+aSNa7CPoPdonpxbRiR/h+uyvg=;
 b=ksNc+6BLn2zM9irk6nP2gCifaanXNAoBHps0tk+nqDqsEok0XN0ysyRRMpYj5uBhpf
 f1zS/gp0yUSTQTGaTCzHObdCh8c6gh+ZMvYkqtYwaYtKagfzMmr71t8xLj5qPFoW5bTa
 p02SVF5Yy/IAuOBHJDtG3lCkz7y1eUNlgYH5WBC/Xf44Ea/wlakg77tIgSyaA/3GA5Ed
 CujH2HbwY+6+Gzi5MgEBbfNgVrACz5LusqDGLOfxpEBwvQ9FgLIUkxKY6D+rPvD61qex
 hJLUN4c8Fldtepto2nn3mHNdOvoKEIOnw5Q5gW6oRqxQOCXdJ0wn3bg/EgnR9NuKaKhF
 dCvA==
X-Forwarded-Encrypted: i=1;
 AL+hErH6cStVii4RJ9Y0SgA3BfDhTEFyp/iYoXgRuQFB6HkRhyFDRMTDJZmNVr2kZ8hhQTDAMYWiY2Git1zdzhuFBvU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGtASe7c//NBHvDGbmP4Y+Jq8OVW0mCreaPKOz6zqrGWzetEkzt
 SJA/yvO2rPejCaIFOmgrtVFpDclDYe9pkf88AMh6gyFEHhWixhmvXsg/
X-Gm-Gg: AZFdTZfE1T2qDM1qjBchOlP9cI31EtvAwLpmrA2QnDdFtCdsScCnWRcspPrfoKVyyMs
 xY/QwppGm3P49P52iejm7aCdQFY9tOFrEIMMAAzJIYUtBN6j4kbEDYenvr0xyfEEOoITolJz2n9
 dI0XybP7CKpRLLqrBJA0iNb0xoxYF0nK6C8qjpsZmLvn6fAKDdOLr0eyKgK5ghA1YvIENV40TEx
 0LyHBgc5BQERSnasRm/zm2K6k2lTGqYO7ewqAl+EdQkmGRe5Y7QT1V/uwLZl1r/lFmq1W6trrui
 PUiilylu7qVyZDbvUpyJy26zvrL7Q9I8CQDbYYpKp86hONRy9lMkcBSL4FakjDFGmk77ioq0CK8
 H8JBPyTO4q3fr1zqUSqY5lfSYm5smQfd+gkVLL7Mi/aig80G3KrpfVmroAUPGl6ybuQi2vdiUG5
 oUMnIFmOxy9Qd3w27EpiAzdzCePr34uaY/vp979kxZhdjy9BDauW3Lm08xylXmJiVL0V0tE/Bcp
 pGfE1DH/sb3v2U4dfhXThbDlLzPw+8xoRbxDdrj5fIKyRENKCaTBAUKTdYrAh6ANJWLEkjpIJNu
 jqc9KEttWVqRZLc6wJGwt6FG35K4n+KnlzNrVNHOha0QmS5zIen9pGKF+NgL1SiOHzjXrCKMEpa
 81ka8VA==
X-Received: by 2002:a05:690c:800e:10b0:8b4:e17f:f801 with SMTP id
 00721157ae682-8b8e327b128mr12018827b3.9.1797822516776; 
 Sun, 20 Dec 2026 19:08:36 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8f6cbab58sm15724897b3.8.2026.12.20.19.08.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:08:36 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Harshitha Ramamurthy <harshitha.ramamurthy@intel.com>,
 Przemyslaw Patynowski <przemyslawx.patynowski@intel.com>,
 Avinash Dayanand <avinash.dayanand@intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Mitch Williams <mitch.a.williams@intel.com>
Subject: [PATCH iwl-net 0/5] i40e: fixes for five failure paths
Date: Mon, 21 Dec 2026 03:08:30 +0000
Message-ID: <20261221030835.2626358-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:02:50 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Five small, independent fixes for i40e. Each one is in a failure path: a
firmware command or a setup step fails. In patches 1, 2, 3 and 5 the
driver is then left with state that does not match what happened. In
patch 4 the VF is told that the failed delete succeeded.

 - Patch 1: when Suspend Port Tx fails during a DCB reconfiguration, the
   port suspended bit stays set, also across the PF reset that the
   failure requests, and until that reset the DCB flag keeps the value
   of the rejected configuration.
 - Patch 2: when macvlan offload setup fails part of the way, the rings
   keep pointers to the channels that the error path frees.
 - Patch 3: when a rejected SCTPv6 Flow Director filter is removed, the
   UDPv6 counter is decremented instead of the SCTPv6 one.
 - Patch 4: when the delete of a VF cloud filter fails, the VF is told
   that it succeeded.
 - Patch 5: when the firmware update for VF spoof checking fails, the
   cached setting has already been changed.

Testing performed:

  - KUnit run of the driver's own functions in an x86_64 QEMU guest with
    KASAN on net 3a45af2378af, the firmware replaced by a stub (patch 3:
    a table-full status given to the Rx handler): each case fails
    without the series and passes with it, a control per patch on both;
  - W=1 build of the i40e directory at every commit;
  - whole-kernel W=1 allmodconfig and allyesconfig builds at the base
    and the tip, no new warnings;
  - checkpatch --strict.

Nothing was run on hardware or with real firmware.

The patches do not depend on each other. They are based on net
(base-commit below) and also apply, with line offsets only, to dev-queue
of tnguy/net-queue.git at 38c446a95ced.

These findings were researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the series and
take responsibility for it.

James Widner (5):
  i40e: restore DCB state when port Tx suspend fails
  i40e: clear ring channel pointers when macvlan setup fails
  i40e: fix SCTPv6 counter when a rejected FDIR filter is removed
  i40e: report VF cloud filter delete failure to the VF
  i40e: update the cached VF spoofchk setting only on success

 drivers/net/ethernet/intel/i40e/i40e_main.c   | 19 ++++++++++++-------
 .../ethernet/intel/i40e/i40e_virtchnl_pf.c    | 13 +++++++------
 2 files changed, 19 insertions(+), 13 deletions(-)


base-commit: 9287b6bb221d039c444faf4176187fcbf09e8bf8
-- 
2.43.0

