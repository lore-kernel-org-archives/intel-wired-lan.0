Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F201D606A32F
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 14:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=aYgk330M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ju3wxdD+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CF8344054D;
	Wed,  9 Dec 2026 14:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fnzQYqW52CCd; Wed,  9 Dec 2026 14:13:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 518EF4052D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796825617;
	b=h0GchsTTtGMjtj+EQdQ4iZH+qn6FecxLfdhSgS7TiQ7E3/p3cGsApF9Z1HJWcIVhMwy/
	 SLAEPTpzyOTy8IgEHMhgHbBHf9DQWtowKJSteXwxoIQZF/NoOjRAThIUx5AdtE0AVbX9x
	 c85Q95qPEPl2c/VaPZE+MVgg+NOLm7Jk8g6xgr8ZKbUIE+WUT8skqi0RfcdmEbdyQ86lb
	 1IXCyenLbXLffbKpNUgHZrNNl6+3zaVit/GPOuIFTct/CLz8AEBEl7WStYYY3M+PxT/dv
	 M9JJPIwKAU92d/E0k4WDNNJtcG9BQiteRDDgoycMoZohiw831rFZkSwCKwnTp5Z/DBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796825617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=Tw+EtGZkxdNNJENQUNZ+WbYLzq8z+9lBz3P7vsuoqY1+GqyfipDfWsXXTtX2Yd+45t5q
	 qcmZTP9IihtKWCKZQVlkUlJLrimrLaNFCqDxhaiRbaL76cb+Ah/bzEWTTlzsfzlw6cKoj
	 LCqQZYINMyOSiTQ8AV+LjPOFdSHpAwfMnMB95PZxc0Tv65tKiPm9HhOwCYtmvhucjyFU+
	 Z4jxfDXHWH/RXEYFIsvqz5nap6R2xcum9b/zfR5BkRe7Myi8toW/tLBrQ5u6sds4vv8yo
	 iSJOunQqrYS+TQ8rom2Xlv4fGVgWKh/JmRx8U3yqKAEAQJn0+f8o/URDcpD43+y0hoQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796825617;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aYgk330Mmi7TN7bpvQJtPyES9+CYCz0U+accYrj5dJHUbGUUMvPVUCyOAlrgXZ3+d
	 TFkP599cIZGqGepksT6TgzY1CjvHY2FkxS2Pu46uR8YWhPKVZ3gcxZe3MFTFSvvV0D
	 /Q98l8N7vHVy5D+NUeR2ZSnSLIRY/3NDD5oJS3rFjLSGq9Jw/vWwErWeuuhTjTEPk0
	 0uBYrRk6Uzm1C7ctJjiz7cuNbQxR+Hck+hFw+h+RnIcNxRgOJukvhfqTGm9kunvpBh
	 R5PKePZ8Y121Ue6EbvVmQYkUdkg5cJflDGkwtGVUu9XVw9hz+xarV8ioPHnvcbXzas
	 6dkBEpbd8DmiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 518EF4052D;
	Wed,  9 Dec 2026 14:13:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ACB8D317
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:13:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9269240127
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uTwh8tb87Kki for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 14:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0B03440118
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Ju3wxdD+
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0B03440118
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 14:13:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 389444005A;
 Wed,  9 Dec 2026 14:13:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6170A1F00A10;
 Wed,  9 Dec 2026 14:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796825614;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Ju3wxdD+Z0ulH/PGJHK9opRG/ZsT8eO54CebHzv9Nvq7eVh2Vvsl57bwKtX9aMkDV
 ePFp4HDm/wWFyPwm7uBEtvRDV+0PesP2hRc5By4Oc1uCjlb8lDbEpw4Iumw0TgBkDC
 RHWOeXSFSHVxNA4Tbok+6U1NBBDNCX+68B0lyRPs68IQdhpzYhVRwp4fWxLP/dZGVd
 LU762YpECugUrPJThG/ElsdOMf0I/rMI7m32cCJe1lHk8UBOx2qH4mT2f91wKHS0X6
 pwrzg0Hbvbq+BA1c0ZU3nI4FPLaBrTkU+CFNf1lLlX0JbDeCweY6SegygxG+x94KV/
 xDCx+GAhmzqug==
From: netdev-bot+sinfo@kernel.org
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Don Skidmore <donald.c.skidmore@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ixgbe: report active DA cables as direct attach
 in ethtool
Date: Wed, 09 Dec 2026 14:13:32 +0000
Message-ID: <179682561290.3307.18334123472131415324@kernel.org>
In-Reply-To: <179682523132.1752600.56310336593378823@gmail.com>
References: <179682523132.1752600.56310336593378823@gmail.com>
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
