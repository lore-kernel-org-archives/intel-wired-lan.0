Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FD5606A32D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 02:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TJvaIfdM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TraD8Kj0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E112E8239A;
	Sat, 19 Dec 2026 02:48:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JJVRuB3IEeaG; Sat, 19 Dec 2026 02:48:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5EE8E8236D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797648525;
	b=AgeQbNlmyGbYiHZmw5wpgN+m3vlQtr2XFOtbzOhxEP0n6brnY1G9wRnJT4m5ZmRgkScj
	 VaksCa0HaXLuXGHC/paZamDgPuvglksKRUHzZa7H0bVGQVQHpaOHXYofJNzoZVdx9gA5e
	 BC8zCDEH9WsXcbhNTlX9DWL5y4hdDtAr2gXbldfpneRCDpXVNkOz1U+c/svtrGLkhryyW
	 1Si2iE7YPZwzUPQp1KqKffTgLloMfeDvKeeHFBNONuGP0FmrAJvP43i+V4cl8QP2Y0UJ/
	 1CuqwPIUBN5h2/hu7Uniz0fi5+PMMnmRAP3MMTmoz0lB51kLgEssgso8yd9wY8TVENQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797648525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=UT/9sm1avY45iIwrxQV0odWJGg7XZYyyT2cqnhltolhkqe0/L1i0P1p53F4Aq4gzllE9
	 BSO7LMPJxUPGPME4p8dY0R2croYsm++WyDeKadffgB1ViCzFmeL9+fwjlhwW+55OYrCdC
	 iaIFpa9yjqIEXMu+WIIGH+TYFr+GtM8E+QqaGgZe84btSGgx7bEyx8q4iiKrEs0jsOtRH
	 mBjRs8K99YThVLQq5Q107C7JDsVYjoLRlqgbJZ69dlqN3Ba0WRj9LX0xoc8bQm6AXV+C2
	 Q79VGAn0t90Q5ujDwNgEf5xhp/IjtI6GjOgppcxb0Tc2VyR5fFgyT9oc2PcAdhfmHkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TraD8Kj0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797648525;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TJvaIfdMNYfv28cd9xR6KACUcrGfQVBSbzTdtGJ1cmDWYFgldTtCEQGlgJFx3khQ0
	 2zFN+vTh0Jy9KIvru9eUgXzUWpcYUMuuBndVjhhDD01QUPkvyKd5nAvwf6SffMwPpz
	 Eu1tlIeFS4mrnmQw6xGUm0Ke7PBH5EkpXXMHzMwrdcT7cfo17GbqsQ6cVKzFEgNTqx
	 PgGaMm7nXKmOKuw4dKrG4nplDlrI9fCR+KSGdM9b2eZQytpm20YdnkflZjBr107uPx
	 br4Bdb5m7NdabBkT8/5DYtqhhIDirI/C86Tlzz2pHdu9RttLBU/98N4qt4CO9nwFgq
	 A3JgRm+bW5W7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EE8E8236D;
	Sat, 19 Dec 2026 02:48:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 639219DF
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 02:48:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6115D8236D
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 02:48:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oiwFB5wmiLFT for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 02:48:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6B0882358
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TraD8Kj0
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B6B0882358
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 02:48:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E9B2C60E31;
 Sat, 19 Dec 2026 02:48:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8BB1F000D9;
 Sat, 19 Dec 2026 02:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797648520;
 bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TraD8Kj0ykRDvZzoE/KB1p3XGiFJfyCu+ZLyUFMtSqovZqMa/U0x1g/1SFXEx0Qom
 irjIZstkhpz6jVI1+vvHywKgAmcavvHUvTLxwwnxdYWLI78hCAzSyyoLBAJ1J7RiPH
 wx2mOvyR1uOgTZjQ7un5agREo2unEti94NkwSXAnkE6LFvN8yHWF+Sr1zRbzn436Fd
 8P442+1GlBxjyZEQryQug6FvdN0BX5Z0I+F45l1qkAavkixKG+HiGKgEGqEumv2vxz
 0EPQR1DDANb10u1QM3sE98ow2xQ+Ro883lFVZD7aWhYWe1iSD1me8rLPkQxzp3+yWs
 APn32RsI4yeSQ==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear
 tx_buffer_info
Date: Sat, 19 Dec 2026 02:48:39 +0000
Message-ID: <179764851966.382735.3896111902551740399@kernel.org>
In-Reply-To: <20261219024331.2242918-1-0xbeac@gmail.com>
References: <20261219024331.2242918-1-0xbeac@gmail.com>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
