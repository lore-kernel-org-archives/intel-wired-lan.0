Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02B4606A32C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=llcdLHXx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhFiCJ6F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8322D6075D;
	Mon, 30 Nov 2026 16:22:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7a-Z0bCFTD5I; Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ABB0A6076C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055730;
	b=DQJtf6WyZ+U7jDKzSmyJR7n6DrQFL1b7br7UwFNRCv4mmCPjxMpJuzDIjfDm7M/xzcKT
	 xXcVD+NpJOuC1u5Yideo7QDj5AS762eABZyo4io4c0laX7KYoASMb0Ke8yAnsW7sIm86A
	 Eh6gilgpzd3cYoHUscbUAGyqpxIiW/SdeGuUOAeKL+I67sCL7JIgPkY/hAtOhtVc/v6A9
	 lGWqGQJeEe441ZnEW3L5lV2ccy9nZN8rVX2X/ZUzCWSVpa4FuApCdm/bC5431ghv2P5o7
	 8tuWxBDFItxyNHwiDp53PKdFzpJtCR4RxFeG2yBO7OvvD6o10PNh1jt9l0IJDQ3mwzw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055730;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
	b=JJFL7FZAuVdsb4zzH6qcKj2LTuu/+GuxUsx0c0fEZEq3YtWv2aGjDND6WRSJ1N+/YBvh
	 D3r2rJaveBemSu47BN7FVzdaVTW0UGaNpHOBHyygymQYkofMxgW34ar38QlmUjDQ63cqY
	 wjkOeKRjULC6mV7ndq8tlMF8qvJfGZ7Zq7jgWqSJUhdeTbGkNCEFHcfERggOVaupkRZoh
	 fzv7nF+VLIcVutfNejtnBguyPm1tkGw3OLhyg4rVAq6m6eERDBX7ZHWzLGjkRx7YjUCxP
	 6vbEp7i+j5RJz2ZOD4LujStTr7EStVGrmCSXJ5APZCAnhCHrgUfUAl52FXiWNkwrVTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055730;
	bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=llcdLHXxXy8c3Y72p+fgAKuO5b8sOqvyp16cTHJtAAnbSPR73TjXfXWb98bmM8CNO
	 +e4GTzzkovg/wv7W7HejIFe/kjo2lD4FUyIOM9XGdke+PhepRngdPy6vmfgDOgwJG3
	 qUdEeqRetJD1f+uNloVmMm2/slTGHURS9T5xYK7qnYazl8WR67hT3uXWKc7x4UD3T5
	 6z4fPeBDIXLnzyUK+gCRhJYs5rOMe17dfnHHOTG8QmPQU08ik8VCwpWBt1kQxCV+3C
	 SIF85t347cXXAm7ogD7yUqbpE332qCbkBKhMxvT4B/QN2WhL5TXGnfmT82EHDJ75UJ
	 68EghMHAmBkJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABB0A6076C;
	Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D75C843
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:25:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C8C9E405B3
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:25:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A_VRiGQwPndM for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 12:25:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 09FCC40503
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::636; helo=mail-pl1-x636.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FhFiCJ6F
Received: from mail-pl1-x636.google.com (mail-pl1-x636.google.com
 [IPv6:2607:f8b0:4864:20::636])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 09FCC40503
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 12:25:05 +0000 (UTC)
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f03920c477so80138505ad.2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 04:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795955105; x=1796559905; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
 b=FhFiCJ6FJHCjpdXJG2060flh1FglUNLHX223xyY7LSm1hHQtWeuvLp26bvjDuOPHu0
 +ujpI9bQMKY0Ro3i1J9m6dooL5+U00Iq1e2ZLPFsBHc8vc9wNenHm9N8ksd2KnuyMspK
 fJeefkLaYgpqcQ6TKLT4Xrdsbdr3hG3BP/uWBFNcWHGEBSO01rhmJ4MH1n6RQCVlbgnp
 EqqLL6KNyP5SmQYal/QjBfHsFZyExcUcuEm39Lz/4G1ZmIZ/WPEy+ERdgtG/xXSsrg68
 i9hl41yoPkGdIiiGC00epjqvyvh9b7kFKlGHDR6aCja+oyBuiN2ZKE5SomwnFIQBOX7Z
 rpaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795955105; x=1796559905;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zirNMk5e8s5Jb2CRepc0hxGbXL9mhNnL1bAzS/cyydY=;
 b=pOHM63v0hE2iYXujg7q39WXmmFhvH4Py/6tOc5Dim8bfqHcLjcJn6b421dw7IhBP25
 K2TqV5ZkiMVVKfvsPZJHTf7L1QTYEJ5OWG19irj2YM7ewiLxE6s/saktNi99Wr2Xrbm/
 ThuCo5vLVW5CXbgDODHyqzbI2ZPp5V1OO/xHyyOXUiZP7SJ7vk9eheT99NZ5rUSJW49u
 kh1RwS5OZpKuGbpfkrOZX1yXbQDjES1q6eW8/NYrS/owfUVnDtFoG5FmH2/+5MMsT140
 9HVZBjZ/MvXj2LFbMeW4iATx+yflK+XpJlGdYuJ22GP0+7CDAKnW2SCiONi06kCH8RqC
 i3KQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG/FS2vq8iGCGfEY/WtlQA1io6RTcssQ1Dd1hf9MxIxWvZrEXQDhi+xRBFGZNuoC/yBBttt25wk8zXDPqLTnGU=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+4Kd5oaf9VrUwwHNqZ4zoWQ20S9Wm7c08GhiDwa0mNEQPRt4Gu
 OPtdS7sJ1p8AyGAgBKNwrfLbrL7xzgGgfuFJP8gQFQkEcDsnTXeGam6j
X-Gm-Gg: AZFdTZfKFJmx7koYXpNJYgHUhtQzc6mceA+H7E3OW63Yf10YOHYeQKmwu6TMSD8865Z
 DIUg70+IHWylhJ712YOGfXrX+rX5Ba/LlaWepg3hUCqsnHSYPlzvZevHSBb/bDTGNj+TdZpmnBy
 dVNfTbI0Z4s+wwcfdkl1hEmxV5XqQUv3gXuProadseYESrc+Nrp/rD2M2najQWKGIP0u0a5/O8V
 4iBtEDi25FHr3IVHc9GuQd41x7UwCTFGhe9Hjq+U0Xnp0MoMTBEJuk4Ag5oqSkbfapiOreE6xjE
 fN86kqouf2HrJ5Y4P4iYg6MS0IS4Wp/LOkAaGSQNyQsIXPFPAxqHTmwVDzeERFvooT05Dgi19OP
 cFa/MHjvFSK/h8WpuOpMOCbsPaMVgZtdztHBMvA3zBM3PdmoDL+f+5SsEf9+UKYcaFH7xK0Pp0Q
 y+UTxp6PIViJR1Gzu2wzZkSBLg7TfmTyScI1VJSi97dHKP93f3d6gjNJj7g3o/vcT/YKFw1IYbW
 xlbGJVGobk0xss0WzXXgsOhYal/frUyGQK+1bomH/n3ZYgm2CU/BS6lMfZRVnR/kLumeq/rpmwW
 yjPT48jToOe7BEWLNbSXmOsAlst+zQiNOXgQLUHXWDAPUallromx8bfzdQxZzdRMB54GtCtSoko
 xIhHNZzXkJyetCo9oIqRFvIh6nypX+QrbZu7K8JwUlFK4cA==
X-Received: by 2002:a17:902:c408:b0:2f0:4df4:8985 with SMTP id
 d9443c01a7336-2f04df48cadmr291463215ad.42.1795955105223; 
 Sun, 29 Nov 2026 04:25:05 -0800 (PST)
Received: from bud02 ([143.248.188.96]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f13aa98101sm11203865ad.28.2026.11.29.04.25.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 04:25:04 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: SeungJong Ha <engineer.jjhama@gmail.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH] e100: fix use-after-free of the CB list in
 e100_clean_cbs()
Date: Sun, 29 Nov 2026 21:24:32 +0900
Message-ID: <20261129122433.3751894-1-engineer.jjhama@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com>
References: <20261128-e100-cbs-uaf-v1-1-efda575f56e5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev AI review [1]:

> Can e100_tx_clean() reopen this gate while the list is being torn
> down?

Yes, through netpoll in the tx timeout, ringparam and self-test paths.
v2 frees the whole list under cb_lock, with dev_kfree_skb_any().

> A netpoll e100_tx_clean() that runs after cb_to_clean has been set to
> NULL would dereference NULL at cb->status.

Reproduced with netconsole and "ethtool -G", also without this patch.
I'll fix it on v2.

> the note about the prototype static analysis tool (and the Claude
> Code involvement) only appears below the --- line.

Moved into the changelog in v2.

The other points (the skb left in a CB after a TX DMA mapping error,
the device still running when the list is freed, the e100_up() error
path) are pre-existing and not touched by this series.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261128-e100-cbs-uaf-v1-1-efda575f56e5%40gmail.com

pw-bot: cr
