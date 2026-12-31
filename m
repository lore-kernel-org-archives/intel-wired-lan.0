Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F352F606A31F
	for <intel-wired-lan@archiver.kernel.org>; Thu, 31 Dec 2026 05:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JhvcWbOu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0qslkkN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3867605A9;
	Thu, 31 Dec 2026 05:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wjANi4qfjDHt; Thu, 31 Dec 2026 05:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4BA0E60702
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798693829;
	b=OXXdRC2jYe5iCBB4I+DJAt3/Z17hmhR8SE7bAUQsTDOTh18g96rD/9FwwID/27C4mblk
	 /BM9N9y4+npqr1ldQJC6gU4n0yVeOBCmqYi7vpJw9F4m7wp2MVYlx80aNaYVDWFeZHQ1N
	 zCnvPk0fC2l1OJP9yWISL4kfaeZYKpjXFxK4uVnsLLiGtHLCz3TntSoCO2GiScXAL1INF
	 n4eStyYkoHXJF8K7rGSGNvy1KFpb4uHFMzD7wBpPURBdO1bXfLWWBeKOUDNyjMsNWb9d+
	 8bmciRYOul67G7flI2szEDv24/VkyQR5s43DGtSxqOKogTvist2nw+rIHDCrNxXN1UA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798693829;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=OHQlsIA+TLfs7OZKDKThO/d7M7bkI56lxuiVXwXxnq1BBFc8f2+KrzwGkBLxWfgkMwHI
	 WYXU9pYbhHxiFAtuh8VpmyWOcODTlgHI/7avPMFbAoJyF9jG5dXiXApjHdWbgfY1X0TPA
	 v9HYGe4iXSVhvM8rZsHPSgnO/DjoI/csrNKS98KJFwUxuk0RpnoMtceCsOdME8eKOxDSn
	 MRDTtutwdODzPR4eUuk8VgTQpCGAGHBLxAp+i1R1vsOcr+uKbaV4L7i9ifa3pbSkWfnMG
	 BxbzaLPJOpkh1/t8qdhTp8yx7zVL/daKm+CrFosXf8koFnq0eeoZJt7vD8aL80+SSaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798693829;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JhvcWbOu8fMCnOr+GLRo0x1JnGMxhFuDzuG7jc41JK8O+5T01CeBQX0xTrSpBEqNK
	 GgezA2a+lHduMd3AZ4ySHxuvIvZtXaqWhJt3HBC5ylW/upxtJ3jekhF3d0mD7olSI+
	 7So4qI2bFPhOc/g18Iu5ATUdvHvSqt1BKo3tw6t2cvwHPNTSKuRIP0sgu1Fyaikh0O
	 0E3VQbocU+7G319B2nPz9LLuJ+YSqfq3ptl9RuqwghjCWEXi5AU/aBj5eHvWIH55CH
	 tOSu73gRY7kHVA8OJI0FfKdRkr3WwSNm3uNlGufFC+Eubwc3FoXCLRRKRL4ItpQivs
	 Blxp8AoYdZSdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BA0E60702;
	Thu, 31 Dec 2026 05:10:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E5943D9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0BC4C40149
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NnSWRzbKWLiH for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 05:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 568D94007C
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=T0qslkkN
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 568D94007C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 05:10:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EE7CB60CB8;
 Thu, 31 Dec 2026 05:10:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB6F1F000DA;
 Thu, 31 Dec 2026 05:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798693824;
 bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=T0qslkkNqTXX26IxWmguPEv90096W1u/hzKEEDggPNWMGmYpp/TuMODg9TTYu+myp
 tTaIuFZjbdOcQ6zryt6uRmPUmVDbVu4G8Y1/IyZa2qo/n5J6T1xCczW9vL/Z69gNMp
 BUuhihe+F94240jSCOPeBIyEKyzM3yp5TIQ0RBViCvwR1KbrJWX0M+SaF45Em0QMgl
 mK9flcMsUkSMZd8GMHlHwXgMt8U6speOXymkIfPHNFMbqD80u1po5L9V3+uh0pZWm0
 o5ql6L7LCvAi5wTPpc/aYV4z7fz9PRpHNEwKWsCXTfEDi1tXIHiUVFS1lOk7JuqR3F
 rxMmsgbfxJmZA==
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
Subject: Re: [PATCH net v2] ice: identify the eswitch bridge by its net_device
Date: Thu, 31 Dec 2026 05:10:23 +0000
Message-ID: <179869382363.3287.7093314743148017495@kernel.org>
In-Reply-To: <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
 <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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
