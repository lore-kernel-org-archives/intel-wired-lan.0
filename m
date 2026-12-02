Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386F8606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 23:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=eEbdNRuw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJyPM1NF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 118014F493;
	Wed,  2 Dec 2026 23:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p1GwosbHdg2Y; Wed,  2 Dec 2026 23:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F13E44F48D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796252707;
	b=JjjQMNia/D8JtmuAZJ5LcJ9aRFJkDsfHq9EdKtypr85Hrr3YzORo1wKOZ+e2mFCwrCf3
	 gWYpOsMGX2LsxQGFOCCusT0w4IZJVnPNpBtNNyHEGVWbhRgSqoGYko1SGF48167t5NwzS
	 vwZmOWE4nhoADAdYXKFIvv+58/Sfeml/7ftmPDK/uhHtCCYPS9UtSx6UIsxQvE3iGGDWI
	 fOHU7oNC9FbIDzrMIRw+9E7xXX9avVL3CHxKClUoUJOiI/kMGowznGCaZauESSMvlxop/
	 Yu282ysjmUaiP+3E0kIAcY2Jrp9VPTBALodN1nUZOUgO7a/z62lDj5fD8pGmMqke0aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796252707;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=i6zt9SleG8XifoLqRqYjdq71UJy9tGg5Ndjk9KKU0M9xX+ERYEHnw4enMrMUkpbwDdmd
	 C+51Zs7vi2ngnb/q2wO1o+9DiXhbDGb/SI1obKqdtavWTZGXPanudS7uJICEciJ7f0vJb
	 hSN8zhspYMuJJ1BB+VqxwhWIs6KCh4pD3ASQln2JYUyg7tVPaDx/e0Ga+FbTsSa+i5hAQ
	 Kca0nLcpHHSkYSZUoOvsiJZw58qkztQphWUV9qBMlISd+4r3Fqdp5dsWp9JqLFHgppu/V
	 +2KgF2XzDxBOoWSlAeZOIBw9GtJly1llH2EkRtAeL1wVn2IEJPSN+uS0JOfuzhDWMjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796252707;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eEbdNRuwCPGdmm8j8Vtsyy1XWjiEIrXxYmDPOr8iAGqKEqJz9pdtWa64SbAZ1Qng9
	 J35jXjCENVQT8klM9uCg9rz3P/tht62SpnjfTTwVRvsdwdijTb1JRDQ8l+opuHXs6w
	 UClUg2txJ0IS3tGWtE8qI4QPP6NL0eOGwbcFm7xrtk3VSx3ptProy0LWkjXso0ji1f
	 JKIa4mD4qnxNOz2aQqFVoIzMB4+bsmLfbW1aqdrWgkROziU0XY96ND60QJIw4lyyyj
	 NPxPDfB8bzF5XK5pNhvE+xrRjqkARo1yci2zDDjx7EEuB/Wxx3x+IlWvqeCaKnzhy7
	 ydLusr5/pJRZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F13E44F48D;
	Wed,  2 Dec 2026 23:05:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D9EA39B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:05:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F1BF8716E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:05:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8InZJ5cDlwst for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 23:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 95B5487166
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=VJyPM1NF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 95B5487166
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 23:05:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C6FF60CD8;
 Wed,  2 Dec 2026 23:05:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5211F00893;
 Wed,  2 Dec 2026 23:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796252703;
 bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=VJyPM1NFxbJwEhOZvKxmpICFF5+2TWlPKIw/8nSFpTQr1GfOa7c5SuQywrkrxMAbH
 gHGQ/7yI7ub43QQatsJvVGZmYUz8DpMWpX4lKNvOOkYqBltqSTIH6zDnpyT5apd+Nb
 0v0tUW2o1TsxoTmzvy4Gk+FcYhGFzm0c4Tz2pQbVATrfPHjFM3zGrXwPYSfi+tuS1h
 PmcKCpH2Ao2ceB76dHBcLFDlHFDIfuVQR0wwK8byxBg2THgeW23jaFWqtwg4QHw/t5
 ns6M45WOu0fbfLmKkxKlgEma/eLTRhhUwAEInGb5SRDBSHSfFSmNw5iET6iev98ZMp
 Wi+UPoQAm1rNw==
From: netdev-bot+sinfo@kernel.org
To: Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak <michal.kubiak@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, kernel-team@cloudflare.com,
 stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
Date: Wed, 02 Dec 2026 23:05:01 +0000
Message-ID: <179625270161.3305.18367361901357936905@kernel.org>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
