Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A2A606A68A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 10:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=03k0H1Oj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLZYwjv1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8E9040ADE;
	Thu, 10 Dec 2026 10:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kH2hWlzbJFdJ; Thu, 10 Dec 2026 10:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 649AD40B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897940;
	b=DZg5oPD4qSMOuAkgwFBujrmmlfrfmdiCBxE8IRV3r1msNM/kCZrQJkhEPVejQOxgc/Pm
	 mcaBDiaHgdFyV/SlQylS+nom1Uja0gRSt0BpDEjOLbnRRdjjzmHgRfBZt4vWDNxoBwlL9
	 B4aSomuz26VDvg+8CQDbO8Zly8GgWI3y1wpAWDuGCpu68xpGHujOQ3YZ5NmdbEwbS6qnh
	 5E3DmqtzoD1WL78IEHX/PzQp8AfojCZFHbeGOY/1KK0MhtQ4jOsCF8YUwapIn80c0yeWA
	 QFuVQJaiNoKmR/V+rvJIVfWNZI7OFBnB8CPgp7cPR7zo042x8Ux6K2b2XOxYbwzJuMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897940;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=aEt0sAbVWGoqPfJivGS5cQlA4arv7wRfVIlJdcdguaHDousTgQM9ja+ZjMifRNCHTvMt
	 l8MQUCvnZJbKUzMynR4hRXWB9t4SCLwen1EYIHn201twrHKzXUnfmOx/XawFLNQeqjHrC
	 58HSl03ewJO3PfGs6lCAA1bixKSr+gZqE2ScUkkvnSlVptYrd6XpWeEMmpMZXSiNj7Mv4
	 1NyGJujQxGops/bjR6h+NwtPXs1K2PLnBoOM/aFCPaNu+uNyH7GqPUPhW5IC7us30xPP9
	 7L5Uz/LLzuoYOdQJ1rIwEY44k70Ew2bA5CfhFWb33i8MSRBEFB6x+Fg0ygrOxheXdBA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796897940;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=03k0H1Oj3Hi8CypCVptBArZKh+EL7rUcSeoVa/JqRGh2DxoURgfmvYbxS9aS2KPgf
	 /HlNAAPeW18dzsgL41XfyuJ0Uw+lSPrTcSloRkoI4q0oyyq+ghE/8tE1j1sqbWjXxX
	 5AZZWEQ9Y3v0ayaDLx8tuaPZKX24+OL6u1YGMxKHMvyuG97lLnidbpm8yEHEZiFwqa
	 7ZuAzaD/4u410t0bphEZiFWp9Y3PREcgSefQcbZPW37Qv8NlLwy+EpCumT4ylXQ69t
	 UfLdVoxRs84bdHq6f2BlTbaJGG1BqBeQwWjwKXQY74opYnPWBbHQ/+VYMedzXJMBhi
	 lygrdWb+HXiFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 649AD40B8F;
	Thu, 10 Dec 2026 10:19:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E1F32762
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:18:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D315B80CAF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:18:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zgPRB6fVwcZe for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 10:18:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EAB9A80CA3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=eLZYwjv1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EAB9A80CA3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:18:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C401060D20;
 Thu, 10 Dec 2026 10:18:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387451F0092B;
 Thu, 10 Dec 2026 10:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796897935;
 bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=eLZYwjv1L15lh9L9zQn5m3hSvKD3pG/2Zsk+Nbre3bB1gJ+HGBIbG7oDJA99GU1Ce
 6XJ1Kcgn01XrbmIIVeucrIxWf/irWU7JwNfbqptN+9w3OzsMkfvcfz4F/0Bj//CxsN
 se50isDjxKMHeBtSvq9gKyQZvHLc73s5hHQf7iI2Qe/ydjrKXVKF7umgjRT9Hv1F2h
 xOBAnmfSl6yEpU9kVqeN68PybsyjHJk4tAp3Oj8hSaAEJt2g7vjxDORbjc7bxUnzV/
 Ik9rsL6+709Fpn1A5n4lWtfu06nvlaDUG1MHkdVkdtG219X0hskpoZNAaG9F0GjFpu
 UsbVKmdQb0WSw==
From: netdev-bot+sinfo@kernel.org
To: Karen Ostrowska <karen.ostrowska@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com
Subject: Re: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
Date: Thu, 10 Dec 2026 10:18:54 +0000
Message-ID: <179689793472.3307.5147653355057662922@kernel.org>
In-Reply-To: <20261210101501.1314320-1-karen.ostrowska@intel.com>
References: <20261210101501.1314320-1-karen.ostrowska@intel.com>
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
