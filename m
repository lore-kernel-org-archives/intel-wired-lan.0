Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BE3606A687
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Nqk00I59;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RgveosvL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 08C8380E2B;
	Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cR6Uq5Q0tRq2; Mon, 30 Nov 2026 16:22:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E89580E21
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055729;
	b=b5TJJ0X60qyptpPn1M14lCgQlz8RJPGWqSAhbnG6SXc+OKt3g4H5CK8Vpur7kW3tv1FR
	 28C9ZxJXzvm9ic2rVmo+4hD/0aXIedVxG0MBS2ZbHkhp02OnAMaRQ6zP4tRhx9hOmHJyl
	 63nIvP4rZLx/B7v6VEPNQkTShcI7KBZk53cyuhhXHZidlRQQF8TN4UzJQzxGsy7O+/KGx
	 GGK95WfUgicRIZ0MUmYnDvKxHlxZZNjsi56JnWfqBAWQDcDu8+zea/z5im/efGOSD++W2
	 /KUu1Vg9KHi7WtKVLCCEe8RhrUYltXXEIMOsqgHt+kpn6e+OP7D4kt7q/hav1XNYfCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
	b=TaBq1LYaO3INB79/9h+G39/3THvuKAlje+acxX7HmZA8wAKO2tuK716Wf3BPnIkIyl9Z
	 1CnkKjDQKf8ASK//xr1i0gSC3KQMM5rjgTcC6m6LLmdrZgnGSylugCln3Vehl6/2aDm4Y
	 7T3el+KWeSTdXyrUUFEhH9p8QCy0CAEAP4Kwa7dAe1rxNXw0MDHbOs1L8RYtXYsseOJc+
	 57qxXPDXO4b8VRvLhZaNecQk6a6Yuy/NgcZf80Fxv2gYiQ7WebIANLyli9OycZ9bW1IZl
	 75nyQEFsFoV6mCwJJFa6A6KVjxAL7pxLzmbhihZwuZSaZvI5WQoJ1OkfhfNogfWmpMg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=RgveosvL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055729;
	bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
	h=Date:To:From:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nqk00I59y3kh3n+7+livnjS6kpebJ1U+3ndPXIO4ZgHMj2GKk+R4IXR+zOTq+QwWE
	 nMBmPzurelvpiBiNYfNf1sA77+tS6ReaStK54tsr/WM/GsZfczVAew+aQpaepacLKM
	 F7SbI9YRS0ayWIj3EUYDUXquIfSt3REdN5em+uQ3N8Y1nXSBQWkJDV5NXWYk2a7oQ+
	 tFqmY9hKYjespGTgmXmKKevnYD1Vzn1asK5snYKbo2BqsfIawHAK0+kRXId+nyldXC
	 gz9jwsh6Q1ZUDE1IM6iVI99x4TW/TeSRfXpgK9FgBQF1wTG3LFHdA2nDM7nZoSU17I
	 2jDiJpCIMPqmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E89580E21;
	Mon, 30 Nov 2026 16:22:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5400F472
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 08:04:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9C48780D3D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 08:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vU3UB1NUsvkO for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 08:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C188B80C77
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.9.210.45
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.9.210.45;
 helo=mail-06.mail-europe.com; envelope-from=lee@jaeyeong.cc;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=jaeyeong.cc
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256
 header.s=protonmail2 header.b=RgveosvL
Received: from mail-06.mail-europe.com (mail-06.mail-europe.com [85.9.210.45])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C188B80C77
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 08:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
 s=protonmail2; t=1795939437; x=1796198637;
 bh=2p3yGaGyNoC9BYW6u8qt+PhpbRdT80xnUF6VZSY6HZw=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=RgveosvLvnzrXSvSAZ2ncKg2DltMeEaqikkMSjBDTM2mn2hln7/8+558wqLZ1w7Se
 wf6ggN9new56cJ/qUlrArY/ctI9elzScbBsO65JgH7Nb/hutgAHa45Idcd8o2MVjF4
 RykykF8hCty4Sum+YtJsFi1seA+vrpNCgFDe3UYwijl42ezRqEdIhUG8Ddd6WY+hV8
 15QgDVm8d/PDONKr3HnCO3PCtADg9v3AXYKPO55O/yf/OlaLzCsbqCUET0emGOSiEt
 tyHxcHQhNznrx0udCtNgYBcRbiCL9YQZqtHAn6pVNs2JmxjgxyMPflOtsZPMeRkj2/
 EgtNaMgzv22FA==
Date: Sun, 29 Nov 2026 08:03:50 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: fix XDP ring leaks on setup failures
Message-ID: <ImokWxi-fpVfkOgEpFXL98HW_WOhvwYkhzNlE_4JIvmN_COSZGfZD8GHAQc4awqVtUsQ3qx_jenS8JBQCjhEhln6P7MmrDkl2B0qrKNTCgc=@jaeyeong.cc>
In-Reply-To: <179593223468.3305.16477800614102184859@kernel.org>
References: <20261129055937.273668-1-lee@jaeyeong.cc>
 <179593223468.3305.16477800614102184859@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 0833c64524d91b0c6c5c3f655d17d5fcb9109ccd
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This issue was found by a static analysis tool, and the patch was tested
under QEMU.

Thanks,
Jaeyeong

