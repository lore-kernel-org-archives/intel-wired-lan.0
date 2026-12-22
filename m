Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79BD3606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 19:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=jEI6b3PA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXyXcqrv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F97760A8A;
	Tue, 22 Dec 2026 19:09:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id laZa_rjyM8LQ; Tue, 22 Dec 2026 19:09:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8753060AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797966568;
	b=EN0VTAv5qu1fOjTFb/MsHY2xc8SJ/dqxqtJfnFVdAOzODf9SWgriQmWWiB2O/hZZX5j1
	 MWCoq3f/2YZ21eXw5IyhMJhK9IiRGST2c/ZNwkbsPfM12LDxpaWHECjs19t/S3Apf53cT
	 YTSyOc7kTxmjW4JATV4hvpeq+4elTNV1ovfkCNjc7qFGT/i/eAIzdO9tQgZ8QN3PJ6KF1
	 exLNd4uKAF0uMc3hkWfwTZEH54xKO2wmwpccWsJDrq02TdlQS2voPeRjfWz2p07sQbrUA
	 dIGQggyF6FlrNTwBK3npCq0L773ddyNCWwR5LSVuCaF/IWTih66W8wQpnqP96CnW5oA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797966568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=UljDYpCslowmP8VD2CPWiOqy3y7W1I7G2iYQRZJ4aqg=;
	b=hyXrygy0KVNOhbewU1O4sLp4OdMpvd2C0H7K7kx9kYsdOq8KlXmmtdCIvRSMg9TDplqE
	 eqbSStIZul7AFN8W8HDbRU9/r26uTfKwFwXzUKbYC3h6poRivlgAJZGaN5ZmOLMWbheIK
	 9bnI+6+beuQePzt3zdye7gbOhDeT3oQeCIbUNtG1P6dZHusYyTXWLQLLHIZqZ4KsH0FWr
	 2i7hZjrt7/rwd3XAYc4jUviE5KSLB436wknYTmmFL7hWIkJ4I06LRngy4KqTymZSpOe8c
	 TYtKzWp8QsPT3KK9bzl/BnGEpu6jnNqS+ptWZzmcvfMtQjZymxuOfhMZVjsqJtPT8Ow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OXyXcqrv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797966568;
	bh=UljDYpCslowmP8VD2CPWiOqy3y7W1I7G2iYQRZJ4aqg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jEI6b3PA8BWPaUzJHQP7oE15ygXU5l5FoPKUr4Yrv98FpG/bLlw3P52sxqOwfWCsc
	 NKZgaH+KVtmezkodygE4nY7VbP6orWDaxpG9iN7wdA+xf9VVN6JKWqYkvY8IpYQ+3j
	 c13WU4VAPG/kMaRK4aUrszvzEwF3p3bNcnK4nqaAkje0QE+2g3vmUif7WnJYen7V6h
	 ePXNE3/qQyyCbcO8kgqkDyc9X8tSzGBSbKtov974Wh/H8TjkXF58HUpK6PGtnJy2nu
	 v4Nm4lBmsBnHiBVjjAyBKT2zqHTsNZVMXyxG5Anv6wmpcv/mAUlAcBJdDfZ7zrhVWa
	 HpD0FeZWz54NQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8753060AA8;
	Tue, 22 Dec 2026 19:09:28 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4389E75
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:09:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 355D260AA8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:09:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LRzL-fkUn-M6 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 19:09:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4FB8860A8A
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=OXyXcqrv
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4FB8860A8A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 19:09:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC31B60DFD;
 Tue, 22 Dec 2026 19:09:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F191F000D9;
 Tue, 22 Dec 2026 19:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797966563;
 bh=UljDYpCslowmP8VD2CPWiOqy3y7W1I7G2iYQRZJ4aqg=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=OXyXcqrvkzMffPmn0dJxTR6XbPvkiEtjNHR8Gr1ITPd2emVDD4iBMDS0RP2UvlBCz
 ttABI+Q/nzC3qBWzWANU4a/D1o2A/j1wcOyo3+I2a3PO0zfbPII4wQdhVs62mwpkqA
 ME69bgGohJYt9znd9BWuGkC0s3szUvpsOFGjAsPYDlPeDAtSo2NZOsPJWQjzGbhCH6
 uLQB6S64RKQWRmOXk+wuf3EY+2LzUZ4AHe911+7NGm5a3CRE1EYbIMFKG5ZJcLYM07
 djZ5EhTUTH4LQWjjm1fibgg5FzPN24i2wtX9nFtFbWrevDTQfwaNeo4tAwcFlBGaGr
 rTgeWA7q2mNTw==
Date: Tue, 22 Dec 2026 11:09:22 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic()
 in ice_is_arfs_using_perfect_flow()
Message-ID: <20261222110922.76537d70@kernel.org>
In-Reply-To: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
References: <179782992657.3852368.11740766563124460143@otcaix.iscas.ac.cn>
 <sashiko-outbox-281782@kernel.org>
 <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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

On Tue, 22 Dec 2026 02:54:20 +0000 Yang Wang wrote:
> Found by static analysis and manual code review. This is a cleanup only
> and was not tested on real hardware.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed

