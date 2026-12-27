Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811AB606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 07:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=e18hok1x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8Cx64mU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C03040552;
	Sun, 27 Dec 2026 07:30:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GQMxt5Q7ynhr; Sun, 27 Dec 2026 07:30:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BAEE2404F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798356657;
	b=SPL5uX0Je8O7LnGEthgJ6wIGPx/Mj5EOtSiTyDJGU9QHEYnPiTbMY7HWTN3B22f9CLnx
	 rA/yQv8fW66lRktAMORuEMASdfzMqGdKtg6KVn3udLexr1XTMZOaUbG/Pghw5G2YNIuFr
	 t5CVilRq6HzMS5IgNNwRrm2pg1CjyfiyIq7Q00ZsVNJEH/DuEhlpf79wYAxWrgUO/maUT
	 ic2cQc+fkuSPCSrA3cT2l+P4QzIv/5bkgmG9v8mKrUQh6+IKcRcxoHnGlYKGGTDxX9ryQ
	 Cp6FukxN1FqDd/crjlCiUx9teUX4ChNDoar0In4RAFQBRhTuCUN+WzQEVeyUoNZGgNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798356657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=ImwiMtik/s8BQ34d27oJmY02fbS97OnDCWOqN15SxjjkHcs4UiIEpXu1se0x7SSMZvYU
	 vrwQUcp+wkidOOVxrWuDK0sMAdEldYuFlHTaa5v+05HiJ33zsDTAVbIdo3ZqgLwv5+kSv
	 RuGjunmwG14zY2J2WaYzOyGR90o5N+Qu3shbght+63doXIV9dwnCTxUo3M8HTz5bMBJt2
	 pgsPSlaynLkoBqD1rEnP+wUH89YuvDUXuIGSa6BQLjrMWv1pOoAgX4FmHQYRVH//fDNio
	 +f5WzierxDtW10HCPO48GR4tcROa6I4J2DS2Im366y5yrljqPPMLFMqcrHpreBNBOEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798356657;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e18hok1xpAADO9lH6IFkRyauKh0zNHlTh9hpDvQyIFmxYoDq08ulucGdbrgEsPoEa
	 MJt0zcRMhVpaRMT7qL861PQkbPKZkV7Riqr4sZsaYpMy4C5FLIYiVkRh3HJkS0Mb/l
	 TVPmrxeaNn6/7M3BZwNVLbQWk7ZYyl30dUI/cKEweyN2WrdX7E47U0hT9rAgJZBllz
	 SMun4HelTxpUJlNbth00hC66UWhE2VuM3NuduC7bqAdQfd4L0tVFla97SLwFjKphN3
	 P45WqkUZ3tpcUwAcd9aXaL+rSb82BDiOeu7oQW8SWxafQ9Lr84MfcMyDKRSHUzuh0a
	 mmSwZOYRM6kww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BAEE2404F4;
	Sun, 27 Dec 2026 07:30:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 186431A6
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:30:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F26A680870
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:30:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7lyIOy7dgdM8 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 07:30:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 489998083E
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=X8Cx64mU
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 489998083E
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:30:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7953E600FC;
 Sun, 27 Dec 2026 07:30:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DED61F000D9;
 Sun, 27 Dec 2026 07:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356653;
 bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=X8Cx64mU0Ovk/N9fhR+VfE6b5R1JeToBMYUH4zpdB18de7CzhcR82xH5+IOInLiNA
 0eA6n/9R6F6XmTkgvh1YRdiUyqayN9fYe9jUMKX72WkC0AuLwCBs+67y/vbSAUQUtm
 8ctlEKVFHdUGJ6+mm+Jg2XwYMtzLSufKseRDnCZ21pGeged2jDqZmVZwNXXoGv1EBg
 XCxktnh7P8SRVD8uY6JY/2bSlAlV6VIL3hbC0dZmJo21TwJVYACEKlYwd5M3Yzunw2
 p5IIojIYolIV+PDVfGa9bjLowP5CfJizFJrFN+/bQI3M0h8re9orv1yZC2fuKj4egg
 v9LOrS8LT2FxQ==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] ixgbe: match redirect targets by net_device identity
Date: Sun, 27 Dec 2026 07:30:52 +0000
Message-ID: <179835665205.3287.6209739696115019195@kernel.org>
In-Reply-To: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
References: <20261227.bug110.abb9718387bc16c1@jaeyeong.cc>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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
