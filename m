Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FDC606A330
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=spjTd1rU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffV77jN7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 738E381010;
	Fri, 11 Dec 2026 12:05:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jWSvVE1z_xwl; Fri, 11 Dec 2026 12:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9D61D8102D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990701;
	b=lcxAQ4PmMOsrZyiOzVlR2DpUAZY9WZpJceSbvbNBNOhBTnzohuwLYWNBAj4VVG0qlSae
	 eyNb0TlnijEWzdVFpGzAc3Egg5hZEgIW8WPFC0V/cWpBWrNo75IqrcMF+804N7ndxu2ur
	 fPadhAScKfsFkkUDr9QtwaLYfGrdmPmaS63tnC2PBQa4Zg40eS1DYhOuKk8br9yVMZJL5
	 AythI6rI01Y+CsXVAqQQlbuzfxBsYumnAjb27W5KGYL2S471ey3hdTirdT7eGb2ptHTXQ
	 tiXglibT4UdRsh6n4LYkT6grv1jQgKaIgb13rzTgm5+AuHsKWhoedkas5nkkSrA56HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990701;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
	b=T/GiHhQU3GdHF9q6FfZjelemdd7FWUmR+aG3cOJ0fJXbgv63mTtOpQyTIjLrQwR6hfhD
	 X90kJhsFh4eBSj7k7yZvN4WQy/oFQruznyPZVap1s/TnSJZ1vjbhH0/dbDrWKLIH6AWAX
	 dODSpoIdexoCwif896cP6cLRr7XfR+klm9gFOV7OKqdK0WpDkkNWJtjlZ4bfAu8so4O61
	 OnGhWe9x129ccgfOy0lcgnSW8VSranTGAp4n6vFUjloLQVnfIuweg16XmUmn81IQ4LTEL
	 1h69OaEJS2gubccrTzp3nWG8Ijckw+gpBHK3yu6keEG52j6JU5jnOVtNFME1BYUPQKg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796990701;
	bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=spjTd1rUoXixJOWJiY8toZ/TX4vNaJI2GXtwG7BSvaw3MELmxUjg15l0wuJw1Cfdp
	 zjY+qPJ4XVNz5DBxT/UBHj34ycmirv07UHAumEFK7PQIlReYum8vVlVrEyLl08pj+m
	 VG+eHd6Ia10iK7hYj1pvhpwekA8qD1WR1t6lv26nJ54D3e497vfU298zbrO5XMgJ+L
	 xqYUE6ZBSNJtxgkhJjcprLoV57fMs30bG0RHiQWXsXiByXtfa/UCo2XECON0avfBQD
	 DJoLrEm8bgCU54cuVcrttnDoseoOXVWYC6YxJ5zTMR2m4Ln2eXjjIQA7ofth92Ih62
	 bdJ8TMGPYjyxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D61D8102D;
	Fri, 11 Dec 2026 12:05:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 34C932FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1B09C608EB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:05:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qfxR7s297jMh for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 12:04:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3CA8960821
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ffV77jN7
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com
 [IPv6:2607:f8b0:4864:20::530])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3CA8960821
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 12:04:58 +0000 (UTC)
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-ce18a820a28so501695a12.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796990698; x=1797595498; darn=lists.osuosl.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
 b=ffV77jN7JW9UKip/GBoUy2AbOuLbpa85qsxZmA5GJMLKKexDQt81bEzXarx6uXK/Jd
 vyLlw5gaqamRA6z0O71LQqEfFRqJRtCbP9uESmT+GCEgfhqbEA7ivVw1yPjxAP8LUF59
 oKoDuojp3gqdGIgdDofYw0guzZAQ9zFLSFV3z9j4g1wsBm/L8cx5zpVR6mofQxZULUis
 PII+DmvfDBdGOWeEelbn/UPal1f4tzXILebBdNi1KBNwm9ofwDfaHIPnSVHzbHbvFuFW
 3YtUIltxwuQiGs5O3CnmOPVKHfdMXAJusoD8YjPlBx4+G0CzklOSjiYPXhFfu5vG21Bt
 thyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796990698; x=1797595498;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=t9PxpDLR4RUD7hLqChyhD81HrjgCfVVYWVEhkpVv6fE=;
 b=QrSl+X5IlTy8H1gRphiBLiFhYwRuUzObuWe2EYzOWN36I4tm1Y/RuqEz2hlAzGG8Vf
 RSJUpNRbKxTRDFdVqZAMXXXlXTDn02WJf06kRfnEsvMR+NWOhrTFhTK3mv6TXvdL90hn
 D8nJdAnClyrFOfdJur3YT7+aRdpMtgAXi5MsxVEtlFWeCF6bqmOXOmr28IaJne/mfNGN
 kz1Mjfv+pBiVmDTiDW5fTRq8A7h3cqBa8dcWlJr0kMmBMbuXtVASVUde2upzB6fXHZSk
 7mA6GtVGvUBdXH1oGoJ4bsx+UKjbl8Tg4MxFQr2tXou7dJs0MQpuMy2lnIZ8e7GZJNJu
 /qMA==
X-Gm-Message-State: APuU4Z8vV4xeNJGEOt1kPc2cCNjns+b8W7/1SyjXExOm3c5MuYvUxIYi
 OkY1obLe46GYvHiDGLWaicOwINSC2o3Z8efYVlcY4xVkTyGpSKzqD3bl
X-Gm-Gg: AZFdTZfJmjZqcqnVzegWflj9C5XdiPeQnLTPqPnL+IT0Gc5MepE3qYdmbflsk8NZr1A
 lFgN1eq2Cf06Lfd8TaZZWhjJ9lxrtjQM1Qio33EV9pfDBxBDzaufMVnso58b3dSGb2pVWIHE1S3
 8y2YS+KTnGMLYNe1JjGme7S3ONv1AZYiZbq5U9qCSbKZfM7XX0eOI2wo2s5DYbCDizrPhLOtG0v
 Hz28qyuRMHnA3rucEACKHTCSEwAzk+QUMHOok5WOLY3IxASi+XAiqN9lepinpG2o2PzHMu7hHUH
 zXdPCKMaI0dZpKc4Yfy2Y0Rs9dmCt9iIiVCtXQ04RL0L4wlwc1Agsvax97DKISh5fLjHzhKR5nA
 1+eKtb9APr4k5hjzRVcWycJ+vK2pGxDLFMWestN6vuLZ5SX25EKN/hXVE+l138Gvrelvn6C60h7
 tNBQWafE8OIXYiBaxZM51NJNSTJqHqL+YieqbV5y/ohXbBBSq7IA1mctAdCJrQVpxReGlf58SOW
 Z7WIXyYHoBVRhzzFMGnT/lpU/GL3DuaYKcp1y1YE9hsiPP0AhWFe94TiLgk1821HJWXcH6OnnSF
 Bcasi9BLvUXLTmmZnJkb37bMZuCARP8/uXMCCEAZUDJ/9aHncW6D4i2NOKSMN1BXWasHpBqClnQ
 ChKKx5XCza8q52Pr7PdaaB5AB7esaQypEum1aZC/b8+IL9qTd/tPPNFPfWupLMuH6cwTqnHqL0x
 x6
X-Received: by 2002:a05:6372:45aa:b0:3f9:9114:8055 with SMTP id
 adf61e73a8af0-41f33dbcd90mr2745575637.59.1796990697882; 
 Fri, 11 Dec 2026 04:04:57 -0800 (PST)
Received: from [169.254.3.1] ([143.248.188.96])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce19621ca2dsm1363929a12.14.2026.12.11.04.04.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:04:57 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH iwl-net v3 0/2] e100: fix CB list races with down/up
Date: Fri, 11 Dec 2026 21:04:51 +0900
Message-Id: <20261211-e100-cbs-uaf-v3-0-4e9f8b1380f8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOPmG2sC/12Oyw6CMBBFf4V07Zi2UlBX/odx0ccUahBMC1VD+
 HehmvhY3tw5585IAnqHgeyzkXiMLriuncNmlRFdy7ZCcGbOhFNeMMZLQEYpaBVgkBaoMCUXO13
 kipEZuXq07p50R+JuDbTYk9OrCIM6o+4X2XJau9B3/pGGI0vAe2P7uxEZMEBrpCiFFQWKQ3WRr
 lnr7pLUkX9gTv8ejBwoUKVFbqwVhtpveJqmJ9hBgckAAQAA
X-Change-ID: 20261127-e100-cbs-uaf-05d7259c64b1
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 SeungJong Ha <engineer.jjhama@gmail.com>
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I found 1/2 with a prototype static analysis tool I am developing. It
flags drivers whose ndo_set_rx_mode() and ndo_stop() share no lock.
2/2 came from the AI reviews of v1 and v2.

Claude Code (Claude Opus 5.5) wrote the analysis, the reproducers and
the fixes. I reviewed every line and re-ran the reproducers myself.

The tool flags more legacy ndo_set_rx_mode() drivers, and tulip also
crashes in QEMU. Converting e100 to ndo_set_rx_mode_async() would
serialize rx mode with the down/up paths, which hold RTNL. I can send
that for net-next. This series is the minimal fix for net and for stable
kernels, which lack that callback.

Some e100_exec_cb() windows in the internal down/up paths remain, from
rx mode and the watchdog, around the reset and e100_hw_init(). I have
not reproduced them and leave them out of this series, since closing
them changes the down/up ordering.

Tested in QEMU (-device i82557b) only, not on real hardware.
1/2: join/leave with down/up crashed 5/5 runs before, 0/7 after
(7 x 120 s, 42,313 down/up cycles across v2 and v3).
2/2: with netconsole, "ethtool -G" and "ethtool -t offline" crashed at
once before; 3 x 60 s of each ran clean after (2,192 ringparam changes,
42 self-tests; the loopback test itself fails under QEMU either way).

---
Changes in v3:
- 2/2: remove ndo_poll_controller instead of skipping a NULL
  cb_to_clean. The NULL check left netpoll unmasking the interrupt after
  free_irq() and racing with the self-test and the ucode load (Sashiko
  review). Skip Rx in e100_poll() with a zero budget.
- 1/2: drop the unlocked resets in e100_alloc_cbs() and set cuc_cmd
  under cb_lock (Sashiko review). Take cb_lock in
  e100_load_ucode_wait() as well.
- Point to ndo_set_rx_mode_async() instead of asking for a core fix.
- Link to v2: https://patch.msgid.link/20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com

Changes in v2:
- Hold cb_lock across all of e100_clean_cbs() instead of only clearing
  cbs_avail under it, so netpoll can no longer walk or free CBs on the
  list being torn down. This also keeps the file header's cb_lock rule
  true (netdev AI review).
- Use dev_consume_skb_any() there rather than dev_kfree_skb_any() as
  said in the reply, so the skb accounting stays as before.
- New patch 2/2: skip the e100_tx_clean() walk when there is no CB list
  (netdev AI review).
- Note the analysis tool in the commit messages (netdev AI review).
- Link to v1: https://patch.msgid.link/20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com

To: Tony Nguyen <anthony.l.nguyen@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org

---
SeungJong Ha (2):
      e100: fix use-after-free of the CB list in e100_clean_cbs()
      e100: remove ndo_poll_controller

 drivers/net/ethernet/intel/e100.c | 41 ++++++++++++++++++---------------------
 1 file changed, 19 insertions(+), 22 deletions(-)
---
base-commit: 861f4e7af2e30a0ab75d0043a41d5d237d4208a9
change-id: 20261127-e100-cbs-uaf-05d7259c64b1

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

