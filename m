Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C344A606A327
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 12:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CsHe2io3;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Yaqz5cor
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A56946085E;
	Thu, 10 Dec 2026 12:44:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2gEp5bLzVNkr; Thu, 10 Dec 2026 12:44:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7B85260668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796906674;
	b=nFX1ZnFJOip0OCcsFvCtjYCywIk9BMCj6fPijnAF8DVt1Fj2fCRl/AUOd0AqLvgaJ7GW
	 hr95WZuBaz6TB4u1drI4DLVUl9PU9rtzVBhFuVB7K9IiBuf4mK8N5jrkKnelCpR+EtiNm
	 ZskOsmTGXhsca1+1Rqu6aYbyYfX0arXmeHF6nJpojQfMXD8M1HrRSU6BUAcF6/bu9m64p
	 P0eyRQlhrZaQSn4MQVn5C0uFKLkXyj7l6Pd88xHkwzZLkfjXZl7vc3zN2UH4ePyEKq/F5
	 87IKyy+3qKo7OI0trXhQz/zKmXllOkVMzLLIl+YZR5HdvgHHgclgEexgFh7GKag2yHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796906674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=I49CeinRHXUKtYQTSwVGHvzcpEzKbIzJBml2Dqz5avE=;
	b=iLjRn4VktnXGT8dKMjjkqsa4SaBaYqE4YI7hmA9go4IYDnCBUi+uotKMgMO7QRc1+O/X
	 vZngJnJ/pKopDRJ7VGAAyNdXpwYNDXrg7vHFSV0NM1TCvY5NxjZ0N5FkKELLmsNnvf/Uw
	 1YTzbXG8qsgQRE6teEg1qSURejVGnt5y/ZpZfznmLNt9fHug8PukIp46t138inkEREFzr
	 tPrGvCIgF+rmTn+hKZsdSm38h+dM38ZdItaAJIlcQiQ4Rbgs8vcHResUVrTm05pFF1Dhg
	 5voPhLFSTl30aqny9eRzUA3d1A8/cACEPeZOO94GyqQRsJWeph5Sf8vTL3PobB1Jlww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796906674;
	bh=I49CeinRHXUKtYQTSwVGHvzcpEzKbIzJBml2Dqz5avE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CsHe2io3Gzjj+50FPh5oviOUjXOcA6/GYFDUALa2y9dto8eqPLfc5u9k3SBVTWR+J
	 5Mmldz1bvOuJpuLYsaYcLOAfahwa0ZzDS6myqb55Dx+LRfeTXLdpKQtujJ1CW9ltVu
	 IKxN9nZNpTEbuWSRRupQjwa+zxX2XV73GQwzFN80b+PXkMZFDK0GFG4w29APLecSg6
	 jgprd/Gi7edmbkMq6RjpzQaboiXxBouCbDFvE6R9UwggNG/rxMxWh7JaEhQReCzBP/
	 +bbEHUENRoxcs2o+10b0pCI5oqvLCG+LA3Psz2QPL4gbRPVU5utmqE7wo9alHQtBQu
	 tPNsrRQVdFDHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7B85260668;
	Thu, 10 Dec 2026 12:44:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A9B976E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:44:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0008181FAC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:44:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGd28W5wy8Xi for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 12:44:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D779681FB3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=45.254.49.198
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=45.254.49.198;
 helo=mail-m49198.qiye.163.com; envelope-from=liguangshuo@mail.sdu.edu.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mail.sdu.edu.cn
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn
 header.a=rsa-sha256 header.s=default header.b=Yaqz5cor
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D779681FB3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 12:44:28 +0000 (UTC)
Received: from lgs.. (unknown [101.76.249.61])
 by smtp.qiye.163.com (Hmail) with ESMTP id 70769afd5;
 Thu, 10 Dec 2026 20:44:19 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] iavf: Fix potential QoS capabilities leak on removal
Date: Thu, 10 Dec 2026 20:44:18 +0800
Message-ID: <20261210124418.150360-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179457981690.2168702.12614327056128514312@kernel.org>
References: <20261113-4e14e563a1-net-iavf@mail.sdu.edu.cn>
 <179457981690.2168702.12614327056128514312@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25ffbac9603a1kunm9073c214932d1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCS0hJVktMT0oYTh4fT0hIGlYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
 VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
 b=Yaqz5cordwmGUtgLdiZO7dY7v8jvd4p/0wGFc0HhTvcutARiNw3/HYEt/zsFClH2jYvWBn+KJlt1l1cWkt6sw9jpxdX8sgiyoBxdrSxREI8CaruJXJwZhZbhBSuEtA5g/jYHQKCOV6FhUHHrMfvQhId7vauNMaIAemPLbouS0x0=;
 s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1; 
 bh=I49CeinRHXUKtYQTSwVGHvzcpEzKbIzJBml2Dqz5avE=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Sorry, I don't have access to an iavf setup, so I haven't tested this
patch on hardware.

Thanks,
Guangshuo
