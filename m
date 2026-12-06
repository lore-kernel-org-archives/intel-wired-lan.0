Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4B6606A33A
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 23:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dCitnfqy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k5rPIv4n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA5ED40692;
	Sun,  6 Dec 2026 23:57:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nnwZSMhPIa8h; Sun,  6 Dec 2026 23:57:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B17740694
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796601449;
	b=hn79Itv1KT8BWYASiw7Y+C83z1D6o8uy4stegl/37jHypXeqidQ3aYLHnuwjwhahF0d6
	 XrByD/6Ow9c1R/snBAWsqd/N+4nfSOG2GF0Hhl/toBQnlFjLcfoEETW0rfu9dduOxob7k
	 KT1rs8DpFMab0ZabhgTKHCC4EcN2RfWqZjAWA/OL4Bo1dxSoVjgaLKWHPQu89ix9kJfdO
	 NlLiQ1plLhmTv0N+1yjSZA9dSyEGeWrzt7E6DIjDMyJxYoaf2QbNYwNQXHiL86dc4goxo
	 Fug6o6bNs+XOvTVxqVOrD8nbpFrYZqpFp0bzOgnQBish9LXvjndNTe386rZ1oH34KXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796601449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
	b=DGWGlo3j9SaVsqztcyc8/H6sI31OGzgaU461RDmZVekDOGkiAtqy3fVhad70ZIqW4OTL
	 0lfQNmKTpZB68o39ScyfGvehPps08emoXkYz6RRfs0ca9PI9+ZZvlKCzjVsbsuVn+uavX
	 PXKfuTJvwFhf5hQJfU9xfVEWTZQw7zPn5SdeuOTuvhMIJ7YsbQQWOso2weQMIeCos44BX
	 G+IzYxMO9MnS8P/aabhIdR76AiX0UIVQPDtE8iOnI45JsdqlsuY2YE5rTBWfOWX5hasLA
	 i/WvbkW/xCKiB+T+OuzrrgWwHeN7jKYx17Bzkqdev+30jLyWYfwY6AjFaSxR5FXMk/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796601449;
	bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dCitnfqyiFGILosFatTb4rGY5iQEi7Ks4z78nBDbRNF8w9+Ls3IMKnldEx9E6DW8M
	 rDH5cZaVWooQ3j47C/k/7MXJYraqmxlROBaweFT757Fg5Oor40/XkwOUEG+/2FSCRV
	 EHVklBohRAPprzLRFwzfL88UXvNjuvyo0n+b+svuZCj3avfkfQ3FliQR2FxIjg7uMF
	 18qsIfcjsytH+e9L3MUknuAWUMfgeVKPHsXbymV7ziyuSCuEgRUzI4jnqiws1HtS90
	 XbQ25vkFCUvK0/3+knHjapGWTncaD4P8wUOvq2IC9HGEby0MEi2GiD68XMb8l+/NeX
	 oFELDV0T3ttlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B17740694;
	Sun,  6 Dec 2026 23:57:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D7F8E76B
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C96B56067E
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iLv1D37d5jal for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 23:57:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E2EF160673
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132a; helo=mail-dy1-x132a.google.com;
 envelope-from=engineer.jjhama@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=k5rPIv4n
Received: from mail-dy1-x132a.google.com (mail-dy1-x132a.google.com
 [IPv6:2607:f8b0:4864:20::132a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E2EF160673
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 23:57:24 +0000 (UTC)
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-33fb4680717so2377124eec.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 15:57:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796601444; x=1797206244; darn=lists.osuosl.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
 b=k5rPIv4nhguedBsla8bzDlGUoeYdqApmGxIkHOScwi9LTh8mF2bNEz77r0WoCt6nHr
 +T2gbAr7C8C8dOyzbn4jVLmv+6rEUXq/PvmsRw+kgR8ANmDH1hH1uN6ZpyPQHkkjdsqb
 6Avka0+sFkjh8Cna7GJagvmjoIu9Vl2vtZNyVM6GpHiFHe8+YEdqIqGLmuIM/QNKzaHz
 s48jKVl5IMW8jsCKYjeFKaD1zyvC03ydO1QnPTwvhz5o2DPiV0fO3imkjZOSOGzx6ael
 6TBGCeO+Mz7R0ST1g6Gzl/YLMERYvDdX484L0rY6IQZgbxhvFMdQsNUHWI+7SWOQSJYE
 eBFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796601444; x=1797206244;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7ouzYBOgpngUPVaOM+ogjbDp6VVfSHq2ARMuUkIJBg0=;
 b=aQyDyvZ1sUuscHrBfLJKh34mhrpWooGP7AM1zf99THodZN8UKgqrlIYF5Yzmp/hb55
 eHuDhOqwbHbWYvrNnB5miE3IKrz2z3cpdzjAB0KO7bUmRT0OJ+rnQ2XBqP7G82PItqsv
 lKnBft2VOVQsbdkgCjU6NpmR85ZlcxsreTY1AQyUyNd8oXRMNMed9ecu6wg2g5EFVtfA
 ZSnQNXNmSJ/U7z99Hq/B00SHGLi7rRU/h/xMyK67AOgkSQZsqlLyuhH99aRdmmkSKdsh
 iB5LQNoycZIBL3NdknawIzjFdLDufDTABBsGWP30JgrsKrhYrQyhNbVz40YqAuT1lJ1o
 FTJw==
X-Gm-Message-State: AB4q+uG2+yys/C2Bj7AXvkdVL0CvxQ8iTTSTVbmF2thr9S85ZftiBFov
 QV6jyeC5JzLu4IKKgMiiwXuvIf7BbHKuxd505SWipOP2x5a/J8HEJZ+U
X-Gm-Gg: AZFdTZfeHWMzesCB7yUcpx4m04t4ixi1B/HoMLcFfqGIxwgPYFnd/eCxD275i+R3Apc
 HNBz4FOk9RxixoJutDQ553HVAfcZYNXu/yljB4b1pWIrlHZN7QkSjgU0uEUAMzEZaP4zUJ3pozU
 /HygIk1f0pvFCI9OnNbDz620Gj0o3oNbkFgMP0XfQ4ahgmWLAz1PXVUAir2rlUawS3MH8EMCKff
 XQVLQHGOsck09UCr99N6v8roMF8CQP0dBe9YGLuW10eUMH6uZ0hfnMSV3HnA7wCtAJTWS9+f3uk
 6i8WJHaoPr4m3t5j6yzGIIiZKx9YCdKh43WntD7xc5fV9kQrFJUKfZQlCL0OMjpMWTiwIWWz5vD
 lxIR0twDSVhknA7X26TsVBU/2b36BSt2zBOT/ULEhTAFQriUHVmsgSUeK/6+oXEpn7HM5CnFdtN
 yJl3dFDh0Toj71wa+Y/2LlPr7Xg0trW5a7D1nt6tAI3Je7wdAVt6rZz0IK0bVEaXe0Y/DMOiyFO
 B0hpq3pnNmS4hPnleJ9VH7voxCY5Ofj0NdMQuvFoH2qVa9N5oO9WnGxncLOiFS1iR6QQ8ckpUvP
 wL4jo3ZJV9BS8Ls/3paJW89MVuTY/IewI29lJODhF0bT/XI7b+ATySfIcs3sP20nl/GFShtmxSu
 QKaQCvNW44N8ZJakjept1+5d1IjcYsSVo/NAu00DQcPjS5njFBaPCmgd1FdBNOB5EoxaiLV4gX3
 jBoOwG1NWRAwA=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id
 5a478bee46e88-38752144578mr12135751eec.23.1796601443770; 
 Sun, 06 Dec 2026 15:57:23 -0800 (PST)
Received: from SeungJong-Mac-mini.local ([210.117.237.143])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5626sm31977982eec.17.2026.12.06.15.57.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 15:57:23 -0800 (PST)
From: SeungJong Ha <engineer.jjhama@gmail.com>
Subject: [PATCH iwl-net v2 0/2] e100: fix CB list races with down/up
Date: Mon, 07 Dec 2026 08:57:09 +0900
Message-Id: <20261207-e100-cbs-uaf-v2-0-0bc54dff5d0f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFX2FWsC/1WNwQ6CMBBEf4Xs2TXdxoJ68j8Mh1K2sAbBtIAaw
 r8L6MXjZObNmyByEI5wTiYIPEqUrl2C3iXgattWjFIuGbTSKZHOkEkpdEXEwXpUpsy0Obn0UBA
 syCOwl9d2dwV5NthyD/m3iENxY9evZ+u0lth34b2JR9qAn+P47xgJCdmX1mTGm5TNpbpbafauu
 0M+z/MHuEYfA8MAAAA=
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
2/2 came from the netdev AI review of v1.

Claude Code (Claude Opus 5.5) wrote the analysis, the reproducers and
the fixes. I reviewed every line and re-ran the reproducers myself.

The tool flags more legacy ndo_set_rx_mode() drivers, and tulip also
crashes in QEMU. Would a core fix that keeps ndo_set_rx_mode() from
racing with ndo_stop() be preferred? This series is needed either way,
since e100 also tears down the list outside ndo_stop().

Tested in QEMU (-device i82557b) only, not on real hardware.
1/2: join/leave with down/up crashed 5/5 runs before, 0/5 after
(5 x 120 s, 30,109 down/up cycles).
2/2: with netconsole, "ethtool -G" crashed at once before, and
3 x 60 s ran clean after (2,214 ringparam changes).

---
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

---
SeungJong Ha (2):
      e100: fix use-after-free of the CB list in e100_clean_cbs()
      e100: fix NULL dereference in e100_tx_clean() from netpoll

 drivers/net/ethernet/intel/e100.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)
---
base-commit: 861f4e7af2e30a0ab75d0043a41d5d237d4208a9
change-id: 20261127-e100-cbs-uaf-05d7259c64b1

Best regards,
--  
SeungJong Ha <engineer.jjhama@gmail.com>

