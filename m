Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF69606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=r9S3hhzU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQy5ZeXa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 88F2040B11;
	Thu, 10 Dec 2026 11:17:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R8elcaJIR83f; Thu, 10 Dec 2026 11:17:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F18EB40B79
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901434;
	b=GKLgGnBx7uzf0Ixmse6NuZPh5xv8ZLuevhceLwYb0Eu45LW2pmSsB3C4ZWwaF5Yh6fa7
	 ntQZTNnAYPv3n2MJ+r2Cg0fCFKw+Wup14GkoFX5QwxR4ou4sq/iDKc76iZAJPTLZBX+Hc
	 q6BwA45KzpuIQkzxtDyyqwE2j4ZpNfCU1VptJZsp3U2ZtoXp6p83FmnN03QXu2fd8Oq+w
	 s21Bqk6c4HKUpTvIImH/KXJqhXbyumxuq4oYLz8U1Fw1Kx6uu3Oe3QkgeWZpqt24D6Obb
	 VOfttyq3Imtc+DdySKZ+MbSQeAJaMFgivnQjNLR481T1Gy+DlOsgJ+tGwkOfPwWzY+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901434;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=oMbBprsqCtiyX8UOSKXjrXZgwpCIebb4nN/KPjS1yU+IGBapJlih5Ui85RS5Pu3mvSj9
	 JrXtccky5W6ulDk8R4GRvnnz0CpO5Z0ujyko2UdPWn4Gpk9hE+uAV6eAxCJFhw64BBpz5
	 h7qMSdvPbDz2PpgfKoa5eCPyJXgHq9u9L80FzsZWe7yR1o9v0+NwJl0sPvizeII5++cDY
	 Jbq2X0yQUrbFcaEpXRxjDCEcCVbOy+C+5ujER79qq5ncEYD3199sXAfBq+dSUInjZA1Qc
	 iyecaMEVyCmaAQAxieFgo8196ADQkeo+wzUB6LcOG/41cfs7i7uomL9U9H6V0VlOzJA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901434;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r9S3hhzUC6aQq0MBP8/EK2gwEKMmD1thrL/QWvwENHZbvxVufwXRgqn9YG/DTgg2I
	 mNgfwndE9r3fNFp5gXW9FCztyUHocc+Et8b0k9fxDrkjMjkySJcFKl1+1zrLyuekiD
	 yo5g4u5rbooILB5QBceML11fUg250V37jREyh2xvuy4mUQ1sUIAZW4Wuzw5rMn21HV
	 KhxpxmlOw9bhwIFWPJUH8nv2KjTmVg4VNmEfBHZ5o4vDvQHJYJGspqA07Ren9eFCs4
	 9Ep76/h+ttp0id3UNRnpzlgm908DHHxdK0WmbPQCBLrOONabl9pf00xTaNPZZgl/BY
	 Iv9To15i4ipGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F18EB40B79;
	Thu, 10 Dec 2026 11:17:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 45D2E2FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:17:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 434F040607
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:17:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BhHykJg0rtGj for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:17:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4F467400BC
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SQy5ZeXa
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4F467400BC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:17:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3E39860D0C;
 Thu, 10 Dec 2026 11:17:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C442D1F0092B;
 Thu, 10 Dec 2026 11:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796901429;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SQy5ZeXaYP8vMBthU4WEyIUJyEKXyMdzJKBOL9k5Npo6Q+e2At9ye7Z3cF/dm4OCz
 41DQ6FOU+fDu7ou0IsXgb7tWaT2quonJ05LYaMdxCc6Hmw3RDtdeo1JhUxHvKe1fHG
 rKGC+6Jg7i7LazcZ+ubEHDTCofsNJ+4aK5B7iQ9FIMWcTDxpI4Oe2lstvExo3Moiv+
 UbSvYE3l6jKISDVZ0Yho28+hNfATbljsBfFHi/Z/vfdDBAjfy0qP7R6HtUNAAT3das
 8XUOYOzuaoC9R9bTRzz/oicBA1LcJK3wzNDCBH2w6sRRqa2dIEKe/ulx9E0b5c3KHW
 JJFIFonptvIuQ==
From: netdev-bot+sinfo@kernel.org
To: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH iwl-net 0/2] ice, i40e: fix info leaks of uninitialized
 stack memory to VFs
Date: Thu, 10 Dec 2026 11:17:09 +0000
Message-ID: <179690142934.3307.13704501275293132204@kernel.org>
In-Reply-To: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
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
