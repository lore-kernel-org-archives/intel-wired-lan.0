Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AB7606A329
	for <intel-wired-lan@archiver.kernel.org>; Sun, 29 Nov 2026 06:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3+TrhlUa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs0X30FC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 801D480AD3;
	Sun, 29 Nov 2026 06:04:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oKNAQa0U12gr; Sun, 29 Nov 2026 06:04:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F268180965
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795932241;
	b=PRmlX+Y+B3tT7JEzhUWm1f5fJ61Wkp07Mu1H7HnkwhnmETyR6hfcPB5gWXo39vrduwkS
	 PnNywf0jmeepycJ12+DZOTzmrPjjMJlyL6YOYIWicSiejhb3LC3Ors5hoT0HtJTbIIxUX
	 cA30ANtj7q5KUAQ3x41itbT040qhmZIykKDuEwZax8U/gjF9RwOiAGereO53jVHkb+ctw
	 dSiI50Sz96uL/ErymPCYayrcLc2aAtShBS400TLHfMTjEjxiRDwNHTcyJUtsXmtnYYtMC
	 KF6XJzKjqXD+Fn0dTZYvls+39YMa0nGWYpFFa29hHjKc52fG1gK6Rx21g7QvBuzRXHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795932241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=YmJmR47qTJGAtDzvO6LpUQ86pHvJqGaYy2FIzmkWRAxUr3p6zSEcgM0+1Cg4c8Btkzih
	 NBELSOirLA0afnA60h9/XrYEJ3Yrmx+pLqFdl5HP4C1ptJBTm/FhxcYyHiLKkXk8FlyXl
	 OFXk243oXoo38hzIYmALs2dg2UTXDZSDbqryLH/dL1Tt+DT209HuBaLF0LzQ9XPuxqNjw
	 3fANFG8iGjsvxQaVQICKXd9q9huIzG5F4Mf1ev6gpwaBl6gX0tawyb8s2yiXzlYebKuUH
	 Zi/k/u6xMmZYdWmgOVIM5P7yHOL7n8r4tmFobPqpkEbq9vaB+V8xT9XM4IrGGQmcx8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gs0X30FC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1795932241;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3+TrhlUaKOv/B8pfU9f59HEd2BvjP+5EujKhwfc6GLwgJcpieAlcMhRdzbjCycLHT
	 rpLNLPltjRfLr5dfUxK1SGS9iuW+YvmMtLyFrOfpJqjFgScIcrq2IHFcszpE2xNIfp
	 nAOsmvfLZWPGzREssPG/DkJU8oKryvBxJO2lkupG9SwLUVdFSNVXRkgb16x5NDhNIP
	 dNeLjQrOjvqZbLWf3udI/qqFonz5dVS2Gc+XizLF6RPPmkwEWHXYlJJrxvqi2HoVi1
	 VMQrtcKKRyl78T7FOfSVSOYxw28fPssvKqFtY3FWFZBgyat89edi1/TWA6GUMafPfL
	 gGU210qUDzHYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F268180965;
	Sun, 29 Nov 2026 06:04:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79E5849D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 06:03:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6037D80965
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 06:03:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PEwHFQEolqmQ for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 06:03:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8346080963
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Gs0X30FC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8346080963
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 06:03:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 63AEC605DD;
 Sun, 29 Nov 2026 06:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EDF81F00896;
 Sun, 29 Nov 2026 06:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795932236;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Gs0X30FCutd/4CQKhTqcW5UjCydXsaAMB5DTc2VZnXvAyhNWgrvhbExZmap0iffSw
 HWvlS0VW3/dHH4mAapHpNnijDEykpZ63A+stMR5JbXAieJQo9FQh22Ggq/gPikMNoV
 8o9EvfyrXMmvFHTH+GIUgvKempkZUl+bMJJGNGyncnOJPeKOmieX7T37XzDxX5yq9u
 oawSexCSE3lBe/lTMzVg5dQCxeSjZxqYEv76VqStS8aXjauh1ij/J9TM+Jsz9K9jW6
 xgGb+JefSn9uEvTZSZrVvsMKKiKaPI35+FD3yAx/wMTLm2LwnoWGbUPWKm8r2pWSac
 XGdUpZEfrGkZg==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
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
Date: Sun, 29 Nov 2026 06:03:54 +0000
Message-ID: <179593223468.3305.16477800614102184859@kernel.org>
In-Reply-To: <20261129055937.273668-1-lee@jaeyeong.cc>
References: <20261129055937.273668-1-lee@jaeyeong.cc>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
