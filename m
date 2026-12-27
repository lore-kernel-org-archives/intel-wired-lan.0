Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CA1606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 07:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yj5jrMb6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dlkkRu1p
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0542B8083E;
	Sun, 27 Dec 2026 07:31:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wHiJZplmt5F8; Sun, 27 Dec 2026 07:31:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 81C6780870
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798356663;
	b=L2fYRjoQ0j0Mm19CC+cxZpUGjQjJ0DG4V6p0waVTHPVCD6iwM4HzrTyIBMhXybyTMnnu
	 YMs+GyMnrQmWvjeTc1efXZtIS96XTp3EHW2Ugax+nzB7RTgSGzr/3/NuutsK++xj2VfAX
	 PHH4E7Blm9k11cuTLOnYl7reku9YVEl+s6odHdB9lV6+NCPZPhDRyphwFXJxndTiyjvQJ
	 AdoHkxFJ0GZgzMO5nZND3nVwkzzIct9HqmdiZyzvNhQXbmfEv/hAUTltOziFeSL7I/rsb
	 NAqXBxy5Nl8XT1p4koeSjp6y0Vh6XlbGAE+kiw4yd4lOx5GvvXEyVYhsMsp1esILXKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798356663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=dsx7DK6TdnDAH85JmjffebpIal7+pP3YuMVJQnQZoYbrug1chI7SD6/VVoZ8uE3spz/M
	 V7MHVavRHM/TTPPUI4jcrF/aUfm4kJQ7/ua3kqEOeCkE4I8NwyBtdRf8G1ZQpLyyUshE2
	 F7U904/tM3FLZI2cEvoPoHvRI3XGp8/65g1aVaslrq09ZyI2kG8dR7ojP07JeiqUX8VbQ
	 Nqpzg8vJrjI4+61HjFyAfTwBJNoaU3b1TS6tMb8NcYMI4FjYhAe5QyOTdflu90JwOq75A
	 gwAsLcvwo+sx3DZCT91DUZIsXagpjNlbWCBItYuVL0G+HYtMwgmR4qXmTwOPiNZmYDg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798356663;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yj5jrMb6yah7JoyNV7MvPOjpzeKU/gcIEHODWUrYbu1IZ/nozq+nNz+9wjDQlXIbO
	 kiMWbpP68sSbxfdmZbR5VJiBJf2IbaaGi/ZKO5ZIktUbqTb06JygdZsPH0JuIrs7Xj
	 hA95EiPfGIGON4wM0uZho2Zkzha9qypJPihTWKtZVrHWOXlVNlIO2anFk3lFYJG3dh
	 tS5gE0NtAEbDNpOyd1MG5OtUx3TSr8t/ZEVg2oudS0aoRBpZKrlqNR+2FSkVWqoqw6
	 roWXi/MZpQXlSAKJG0aqRaJDBVpJHXK7sV9Gqtagl6y6kDYzKEFVafVv6wbzjGC5pm
	 +cHVG5ps1LlyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81C6780870;
	Sun, 27 Dec 2026 07:31:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8A27A0F
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:31:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9EDAC605EE
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:31:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MsoPQsmCpN-2 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 07:31:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C8AFB605ED
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=dlkkRu1p
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8AFB605ED
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 07:31:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E4CC942BCE;
 Sun, 27 Dec 2026 07:30:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196281F000D9;
 Sun, 27 Dec 2026 07:30:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798356659;
 bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dlkkRu1p+1nqmwMPUIiFNNcI3KK+qSdoGnNg3XsSIRl9+uIFVI0RcdxuLDo3pfGxP
 9d1BzlqBSwBUM2kAcW2Rr9hlkA9k6PLuDDMMm4Ej0rz8tZY8DLulFueXw07FXu7rqD
 OvYZG5BeLDIt89oMFWa9XfvTxr40wVbjje3UKOxiUtp5wU8nEQ8FoMTqIuMxTXnDZI
 xpdURJTkwaFK8WzwCmK+e8vIFGk9ZCyo7RyiIOUC0pQyiNeQbE0MxYMOZAvVnio8NO
 yxVIT+1YEnmU/SNkSjoVbRALzvAAbsIYMGmBCgEJxKGnC7yBYvp19LqjPDvJ/gUlRm
 vVfPO7yFcBRbg==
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
Subject: Re: [PATCH net] ice: identify the eswitch bridge by its net_device
Date: Sun, 27 Dec 2026 07:30:58 +0000
Message-ID: <179835665862.3287.4373786024976757790@kernel.org>
In-Reply-To: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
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
