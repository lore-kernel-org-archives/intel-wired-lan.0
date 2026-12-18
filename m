Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECAE606A332
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0dkVrVM+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUOHZgn5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89D7960A6F;
	Fri, 18 Dec 2026 15:38:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PqoSXPBcn48p; Fri, 18 Dec 2026 15:38:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0C4D660833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608326;
	b=WHlYvW10Ozir81PRoQXsHrLA54aR0T6iPZKCquFnV/idEj5Nkw1iwzV4h9x0MIIrC2PI
	 SYcNXrnw9xE3PREeENIAIDIzwqfyG0WktLziMEKYbzkaakPSTGJdqg789lrS0GGmpncw/
	 mP2qddLrp/0RCBRm3caYMRkJkf4AY1rwV7csJ4q8oiCtYpPRDaosOaSHEiIKG2EgFC7+X
	 sJ/G+/ysyUhLxxngT9LwjTzzZM/o3Y/EV6prrDtF7f4Fb6w0hcqBFGBfs9vt1Q+USQM6n
	 3E4lmrkfexoJiD8BoD71Wv5V0/nLnK/nr7jIELTQqIzwXSNMlyLcpVxqIf0bh205P+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dlTwF51x/LhN8z/T/dK84bm5jseipUI5oD2ZsGiewNY=;
	b=ezFcWavvDz+mhr86QOvfOPAYhwVX5tCDMM4wHFt9wipu1SjMSTstIeyI0QcEktsEhENS
	 vyy0PrqhE80gHarvYpmZzYZ40CXgNgD9x8F6oxd83G3DAZvs3LTNayq8OvMzWPc3+Rr0M
	 hLzBsM2/gW4zv0D6vioWkUDDQlLDmXTRh13XDHm9FS00VF5c2xvjOMftkHjL3uB83q3OL
	 eS+DpAhCBbENfpkDNFBjitmcI3q7vlDjuCIq+1K5bNHT4kjXHlKr2I+maPJMEaO4e3/IQ
	 H0hCAb9Obz2uEePsXRBuvk/buVJ44YsVSNb40OFbIsde1Ezp3cgDnAUVImq1YeF6hpA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUOHZgn5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797608326;
	bh=dlTwF51x/LhN8z/T/dK84bm5jseipUI5oD2ZsGiewNY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0dkVrVM+dfA31AX71xOQr43lw1IInizdJFkgl2pPQ3684eIvVeVIWnYtOEU0XVzFm
	 yqoFxYu+0N4Jd9kaha/pGPBClawLt6M8tsq21V6ejkD0fRjtF+JKzONXYT7eNq/E0J
	 YKvG48CiPOM8CIMe8C1fgkjA3NCVCHMsxNee1wFRw+t7llCxyEob7t5/gI1MyVUad2
	 VhYVdIMyFU24Xq4aQupNxJTyU38q/APPAjAaGrBMceAoIeS1ZMGhUdeYNl+CAh8wVo
	 dCvY/D4E9nFmj2ssv6vyaz4BSQ0IvO6fv1fYMqrd9awc0gPek+xDqTT6gRrXfjJbrN
	 e9RqFy4Pl5Bvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C4D660833;
	Fri, 18 Dec 2026 15:38:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 15DF0F3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:38:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 138FC60833
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:38:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id adGQ_CojXNNJ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 15:38:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 70962606ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=NUOHZgn5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 70962606ED
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 15:38:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B6F561B63;
 Fri, 18 Dec 2026 15:38:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AA91F00AEA;
 Fri, 18 Dec 2026 15:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797608321;
 bh=dlTwF51x/LhN8z/T/dK84bm5jseipUI5oD2ZsGiewNY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=NUOHZgn5krhDGgbaLGrwYHaDjTfzcf0FQ++NcSbXUQz24vJQWc0fieL9dwl3SYrA/
 N9F5zjxkCzLW4Ly5Srz3VGN/pQOKc3CZgigtAA7ymj85l0OgstHqgPMaNn74DlhL6a
 +JU8Y149XhQXa5kbdwmzio+QWti9SrPQOJ/jYtC4ZDqI5XWN2h14huveGoMQNmReQ2
 hNxHQJwCYJl/UwFv3H02UQ9YxSPDf1arVeGIKZ38TWTengrr902w8UEdi3IUbOatQA
 ABsqRpHxWrKBd60qi2ET0ybK4BrznBnzb/oihlYsxCMcX8ohnTBCifdr+ehSDi3m+T
 O3hRZfSO4TsJg==
Date: Fri, 18 Dec 2026 07:38:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Petr Oros <poros@redhat.com>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, netdev@vger.kernel.org, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Simon Horman <horms@kernel.org>, Michal
 Swiatkowski <michal.swiatkowski@linux.intel.com>, Grzegorz Nitka
 <grzegorz.nitka@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, Wojciech
 Drewek <wojciech.drewek@intel.com>, Marcin Szycik
 <marcin.szycik@linux.intel.com>, Martyna Szapar-Mudlaw
 <martyna.szapar-mudlaw@linux.intel.com>, Ivan Vecera <ivecera@redhat.com>,
 Alice Michael <alice.michael@intel.com>, Jacob Keller
 <jacob.e.keller@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, Patryk
 Holda <patryk.holda@intel.com>, Rinitha S <sx.rinitha@intel.com>, Aaron Ma
 <aaron.ma@canonical.com>, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v7 0/4] ice: fix DFLT Rx rule handling for promisc
 and switchdev
Message-ID: <20261218073840.67374a32@kernel.org>
In-Reply-To: <20261218073500.53b6d943@kernel.org>
References: <20261202071642.2527605-1-poros@redhat.com>
 <3891eada-4970-4494-a1c5-9097559e6f86@intel.com>
 <4b925f1c-484c-434e-aaeb-dce328f3a21b@intel.com>
 <20261218083524.94320-1-poros@redhat.com>
 <20261218073500.53b6d943@kernel.org>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 07:35:00 -0800 Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 09:35:21 +0100 Petr Oros wrote:
> > Jacob and Tony acked this series on Dec 11 and it has been Under Review
> > in patchwork since Dec 13. All four patches also have Reviewed-by from
> > Ivan and Jacob, and the Sashiko findings are all answered in the thread.
> > It still applies to net as of today. Is anything else blocking it?  
> 
> Please don't ping us if it's in patchwork.
> Backlog is 1351 patches right now.

That said this is so old IDK if the bot will reply.
So in any case - applied, thanks!
