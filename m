Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1766F606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 03:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SeDAatkE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFFqKPFg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C568F60626;
	Sun,  6 Dec 2026 03:18:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G7JFJqZt0rdQ; Sun,  6 Dec 2026 03:18:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8D7536062B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796527123;
	b=WfHnsjswA73LQVvScppY54Kfx6nkxKNzpHqP5zsiKl3F1sSU+qyoMF5rdlO8EMbuxzV/
	 EIZwqYNC4NYZ0FblZTNsN/3roznZ77e1Y1XndiojgtemnmKLvYv6PLlRmPD57/7LgsAK+
	 GqEz1mDD8PQF6aqDZhhWNlgnpZoXDNbetPkgyeffJhEEiYAzLIS+xysgOTYtExR2Mb3rm
	 kdJw+EXip12qXsC+B7QVQ+9LVvchzbAcul9wxFi5pfdVw9K6AedsCmhb5rw/ssl1ptcGx
	 UtM+c+KjB1lppym3XYv8xrraVKDEiNKEGKK1DxhdfcrB8flm1M+xKQ/AUhaEritnY/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796527123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=Bh/zeSpajqL9SO/L0KTvc7NGGUaKeNQVzlY/nOirjCiTgdjJhepCNFoC8Nk3bbyhU7RX
	 tjec3olAzuzE3KLeUkBL9MSqufKb2y+mwRt8MZWro5+krxtJROTg52b73K+AENXMzdtza
	 CzxBS4Y0vyxLG8aX0zthynbc57ZpiGvx0PuFlPy9dQ/Y0p35TlsqKqI8kLqhkNGAPP6rY
	 FS2uxAWNko0yX+FG0HWu+VUbThB5d9K9HushJ9wFZGkdsPNZeP3yynqhwF6AbwzA2vZf9
	 ZXcqE4ZJfm87qixh/zTcO871oh1gbONbq8FijraYYhay3lWWc3qYHnM4OhEYax2CQ9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796527123;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SeDAatkEC2p1WtsUvU+YikEab2cR18x4LVwhTE+s30qUaRSmHPa2fTAIMZuJzFRR0
	 mSqwFEjz8pHu/3pqqDchEkgGTW58r+o/G8M3ZhsmN/5sS3CpEmudLL5m8fcQnzPCEt
	 +eNXYgFG3IF1IfZR1H7YyRQTAaizNSyaaOOKFQjCTn9/Q7ejiLWg1/dNg7ACb3NFem
	 pV8G8/h2OXSp1rSkcOkHMALfD6noHvAv0LcHBhsy8Pb+3ThpaULDfcZYqbWtLMi7bK
	 wsUWRnDBN23oR7lbNwNTeCul5QDTkL5f4jEvgF40Sr1WHsD3zaWT87BUZzYfU8W9LW
	 3nFkqPlWl/5qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D7536062B;
	Sun,  6 Dec 2026 03:18:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B303784
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 03:18:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6879C80D93
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 03:18:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fUKZEsXbBkcC for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 03:18:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A3AB280D8D
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=TFFqKPFg
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A3AB280D8D
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 03:18:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4CC2761155;
 Sun,  6 Dec 2026 03:18:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AAC1F0092B;
 Sun,  6 Dec 2026 03:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796527118;
 bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=TFFqKPFgsUX8BXg6BiyKkMJrfDSE6pTIMyY8jvK1Yq1n/YBoi1mfIyI+1YN2XFlN5
 aFgM7uQwGFXka/yY6R8FkBMpKUo9sOdauscpr4Jk+z4Eo+j1py8HCyvT0OstploNGT
 HgUi1F9lD+91KFEF2vtJZpzTwPjxq+fxFYKODd5cL4GryvFZPRphX6NYz5oPUz+oj2
 1CcHuQhwccrA325fQUEEVuMwIOvNL4tuxFAhfe0Hg/pSvmlle+BrCHxngLeIbNtIpZ
 CMBd8ZF3SV0JGymwKATTbWNKfZRq9NBZX5skt+QXAJQZynw0wawSwnzp3qMYMr1QYt
 Pxjs2sCWsZhWw==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] igc: clear tx_buffer_info on setup failure and check
 ring setup errors
Date: Sun, 06 Dec 2026 03:18:36 +0000
Message-ID: <179652711699.3307.16411516795629618133@kernel.org>
In-Reply-To: <20261206031215.2280320-1-0xbeac@gmail.com>
References: <20261206031215.2280320-1-0xbeac@gmail.com>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
