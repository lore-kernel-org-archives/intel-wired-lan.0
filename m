Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A06606A325
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 07:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=J8vL3osE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONpK6rIH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23668812DC;
	Sat, 12 Dec 2026 07:37:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fU7sc_KneaK5; Sat, 12 Dec 2026 07:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC0EF8127B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797061066;
	b=C4gqKljXWwYzH5ucJQMoU8QTkgDP4IDXlbGlRHiyMf6tWJJ+1rbAAMnwBxLXtoppCZDB
	 +Wf1DOqI4DNnSkBKFGKtoaj0Wy5KnFJsbEA3iE0oD58mUYgRnMXlFquLmTDf7glv6y4EL
	 ZL+xbPi2FjGKfAxPFi5iUzcnHAxkt1tA3HNfWjiZfjD7qKy4CBfyDM8IOXmNUyHBh7zUN
	 6pyxZ9g3kjMuwamb6X2/QeasEl5otcmMCQBge9Pv4gYxgRKO9rsVdCWDYkVumVUXydIgu
	 C0ZhLuiF+BWyiM30I2NBz6j0YLn4ETrqaOUPFS5fzFVZgZKKYLIreQ9DK5tOW79RCJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797061066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=CaN8FWMqj8d6B5tizufFJYngxazVNMVPOExfHPyTlJRPGbY3P38sI6O6GU8+gqRwP/Bx
	 9/ZdK4944oYvFAgIkiMzAJb3g2clwHUGt1SkCR1iJ0WtsrDLQiz8UNmp6Jldd13InMyWK
	 r48pAGKYU6+bOIRLxCCdnhiRe1rk8g8jwdI1IBqUQasHTCI9KAg73KmdT2XURm4LoJZi+
	 zftUiqvVBHgoTBuw6bQzPLR3lQDm7PovHi4AMix9vd6qnLLyYiVYShUazaAnL3A268Fn7
	 rpRUVnqP8tKEh5uFE9J8pYMn5r2b761FB5WDHx3mqMeLc7Y7lFKfxIKT8UzdOYWmxhg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797061066;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J8vL3osEqEU+jWfj6g1qhDVNX+KGSqAaPppNfPaLjAKDGtSGnLy2k4b32/DijM/I4
	 Qk6VAFRgVvSiKd0GrYYnfsAN2X19jwloXI/xlXgxA02R/t48vgqHa5B7zhWhDAzn4o
	 ZK4agj3eHR7MpARQ5Za9/DrjVZr6JZ5w5JCwRKTmNO416zyGEtWSKNbdKc6AGZVBt8
	 IYrZGFBhmEwVEbUrXhJdPqOvDqHzL5hvwNDOCCOPXOoJcO7UkBPnm2xjr2jhuWsV2W
	 z9lmz2AOeMOaMs+tg4rm/YSQPtVvqyY+uAVEIfwPU3AkCTWFOFwQWdJlknPx4odaHJ
	 WZ1QinGcfRplQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC0EF8127B;
	Sat, 12 Dec 2026 07:37:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D7F69750
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 07:37:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BDE1E400C2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 07:37:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8wGi0W4F7mC6 for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 07:37:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D61B54007C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ONpK6rIH
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D61B54007C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 07:37:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 917D560D2F;
 Sat, 12 Dec 2026 07:37:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB571F01567;
 Sat, 12 Dec 2026 07:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797061061;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=ONpK6rIHLrc9W8zCrkogSPqH7kjxX2kmvFxy1RnVS24sbTATNTqN29LdtifWD58+n
 X8p7Z60qf3Pm88tjTq5OkgLfWqjhpLs04eNxTz+2MqDYVUNpMaP9PnI+tpsjntdDvO
 bK9B64tkReTaIBNYpY4YGpymIZjPYA4pxripTTEP/qOlEYxfePayKRLjdtbexuoHUB
 XD5wd38HsUi4FQfpQH/o77eUFyjyZAlCTtMGtPZPqNAMqYQFo3lU1pQ/j5FA2BGTOA
 CgbUep8O+V+twjXa1R6jN3fHDUue/oKgpuJI9TZXsWovsttz1sH0+MSs2tkR+bLwYn
 OtG9Ynz1x98TQ==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net v3] i40e: report 1000BASE_T_OPTICAL PHYs as
 1000baseT copper ports
Date: Sat, 12 Dec 2026 07:37:40 +0000
Message-ID: <179706106015.3307.6224523369069581712@kernel.org>
In-Reply-To: <179706084372.2541082.1987419293392896213@gmail.com>
References: <179706084372.2541082.1987419293392896213@gmail.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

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
