Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A80C606A31F
	for <intel-wired-lan@archiver.kernel.org>; Fri,  1 Jan 2027 03:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Gg8WTz7X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ex4FSI6H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2919B405D0;
	Fri,  1 Jan 2027 03:31:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BwBhz7UYHGC5; Fri,  1 Jan 2027 03:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6FF1A405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798774285;
	b=HlEWnla8sxv5DPGHpH7OhYMYlfiPu22vhwihEVlJBwFU/OMus9UKgJfBwvNMBMVzsw/g
	 CshKNgCGs1AhXbiC9DibZMnZ+UV1SFs+SGv1Uwzcx/oEU8NL8vGKZo6KQAHfq/7xWT34l
	 ZZz27Fe5kdohEBqFtzKHQXgDv2HCAE0Ea9c5AJcoVwDAN31IXyPM0D4m8XKOqIizPc5C5
	 Z2Z73Zl5lCe2KT2F3DaORHAiZzASkiMNLuvrmTc56rx2gQ6ZKguid23TBdSXceG2NGhYC
	 N16hCizfdFncBV/f+jJfOelBam4wwLR0gRNdsAW8MhvwQGcib9hL8PikuyVfj8o175Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798774285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=Qb28GpuVEkVA62ClWkuRgwExJFnNTx4lanj4cK61vrERn8Bg1lYwwR4phGT0ZcygBCtE
	 j2s0uub2QYKvQpnunCPXwmQ2tlWYNUcqMWm4skBjuYl5cdKnHYFKFi6O/h3EyTeSJ/KYW
	 TROu03/T3bHi8Htxnvg5ysYmQXOoKzSLTFWEIrCX5/QJjaq1XJYjbLP1Php8hAEmp9G1a
	 lRjPfo4e+NlZcJR77U62lNGfDR0stQtHQXEsC6yhZDKX7FDWrUpJMExNvCIe2bD8Hr+Qj
	 3PPt7+fKVFib4/oz9Q0K8Qfm/3nlKUYeqXOmufOE6iQB6CCfRWdhU8xVkjN96d9zuww==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798774285;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gg8WTz7X8twdh9hBJvYNiQHwmW2R75ZfIqvB7RV+Z7UCvnKzXrMOfX5n+86Z1ZFle
	 hUn/DRJavyajebxD1/cnW/o839tUm/Zs5N1pfU4tZUq/HIFRuymL9yoskroTIgZYC9
	 yVpliR0dznUgoV/hHB/O2tq93zoXvh8wNWxQ6eWeDzrcxfD5e26AmOVgqm1r60a0yb
	 A/ZX9J+Qqkj/VSzYiug9R3LXQ+UN5b6KncBmLEpdPNOKVPl1GTXkSOl5EkQBdBl4jS
	 Yx/hy6mK+nLF0pA7/ZAbo762JgG5750AsT8Q5lR39NlkujYdbWPgEBAs0KON4exB8w
	 PrnCKWz4Mi+QA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FF1A405D7;
	Fri,  1 Jan 2027 03:31:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C208012E6
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:31:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A72D1400E2
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:31:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gPhByhyucA2G for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 03:31:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 029EC4007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ex4FSI6H
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 029EC4007C
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 03:31:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 95D1C42468;
 Fri,  1 Jan 2027 03:31:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797BE1F000CA;
 Fri,  1 Jan 2027 03:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798774281;
 bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ex4FSI6H1CEDc8tlKkJ1/eKyJZc9OHxFeHr/yNe5+w8JbKvCLA/m8rohUqKs8BlhF
 91dj4e94hxymrPMjDktit4hgrp3LRyJ/U7Fxdl1r+MewMLOMgpJ5JyuvbJ9tewhNlh
 yotJC0lxPcpK5zUvnpVWG9/EdR4tdMfM+D19MtQnszca3tV9CV8tnxb3mwdLeuxDdg
 1jiyCQFKd48W7sQ7oRnWej3ksXZWrnu9uMrqm+crLA3j9gGianifxiZsaN06YXWBMD
 1/HkJ0z9u2luoy3Qw36lprMf66gmG68GZXiGWIlsV8L9pl1Tq5e9lne+NQAzEcLxEI
 pY5NBnieZ4eHA==
From: netdev-bot+sinfo@kernel.org
To: Jason Xing <kerneljasonxing@gmail.com>
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, dima.ruinskiy@intel.com, kuniyu@google.com,
 richardcochran@gmail.com, gerhard@engleder-embedded.com,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net 0/4] net: convert dual-timer RX hwtstamps in NAPI
Date: Fri, 01 Jan 2027 03:31:20 +0000
Message-ID: <179877428002.3287.13797085686116009664@kernel.org>
In-Reply-To: <20270101032431.31469-1-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
