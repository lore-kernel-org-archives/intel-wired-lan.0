Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D792606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0QHg30pT;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ywzq3QjV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5E7A980B33;
	Sat,  2 Jan 2027 14:12:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5DCKdVSwR3B; Sat,  2 Jan 2027 14:12:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C319980A91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899130;
	b=YUrV0/L0tWK4vkn2PN4JcjNqQkwJwvdP2bUlYnEeMtgkQlUBMuTvLqwQ/jsHeeQClUpd
	 PVcHeyOMsJTPeBiLJi1Uz6zzPHK563t7ra3zeK1eOF4Y8ih4Rc99cnZziKLWNHfnDxP9k
	 2YjhvTRYn/TRuj9IORcKYRh5j8PuFExCI24T3LkVDbcEubZ3C+6XX9T7vX+KQLLmD3ixn
	 osa9skP1C/iV5uI63FSllP8giFNEpv5GJ4SeBhhwoPlxf4SRxtAMcbApKmsYnCO/Vt8OM
	 sHvKP2X7jSjOToJW+ci/4AkOuvrQkfzQKa5vVwVUdcREzQhWMDTbSDVwynIIf45SS6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Dsi0DJHJiyr6RiiUMtbTThmZ0fSdN8tgES3Fnhq7Iyw=;
	b=M1F/nTs2fpERqrUdc0V42uW01Jzm+Wj7VvxCvVNa+2vmuHBUDKyMv+Wrwm2ES6+tQ7Em
	 9CFqwtF//wqKRdGPwzWfzanVGqXN4dUnJr8gNBQi9lVDRwAae6/qRv7q0RhaxkUawGjH5
	 HGmyuWu6xUxZz1T0g9nOyK7CiSe+e9qT8FY1mrMROFXn0zcQtecxkUIgBlK2FAH6MAOka
	 ZYmKPYREMuQqZXijOElxR8Ld9VNHP3sMcepFIktXhZZGX7qjNLlgkUrXAO+NuZXknduto
	 4BHTkPAWIbvCABRg1RKjLsUSBc+AZTdXHkWmTx7HPU14/END9+uDWe7scPZIf67TH3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ywzq3QjV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899130;
	bh=Dsi0DJHJiyr6RiiUMtbTThmZ0fSdN8tgES3Fnhq7Iyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0QHg30pT7QR+NCQSouGsvjNb4RJmrgLaIc/5jhRcKDV1Jmh0e9P62/mw7iP3DDsA9
	 uG37xAbVmeG8D+GHNwqk/vGlr+51vPQ+/y1Vv9Onn3sXur5HdKuwo1PT2xmWikjvjG
	 gYRggJGqLo3JMb0k8mjnDG51aoIGzo2A4Qo3HyCHaswaaoUUr9yH1Swruv/OzmNjL1
	 5nBS1ZZjWMzyrddqDLaUs9hAnTpu9W0A8ChGNNwj0rIpcRwu6wS+u5O2c4v02EB0/S
	 mfE8P6jJ+uUzfA2NSUeeEqyhIBP6xRHszZ5dpCP2PCzLSRFCvZUcvraaETWDrgCVQ6
	 tJbniBbtH4vag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C319980A91;
	Sat,  2 Jan 2027 14:12:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E8443D9
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:34:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9033E809A7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:34:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fZWd8hR8O85k for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 12:34:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0992380965
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=117.135.210.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=117.135.210.4;
 helo=m16.mail.163.com; envelope-from=shxzhaosr@163.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256
 header.s=s110527 header.b=Ywzq3QjV
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0992380965
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 12:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=Dsi0DJHJiyr6RiiUMtbTThmZ0fSdN8tgES3Fnhq7Iyw=;
 b=Ywzq3QjVSFpZwQ4UVzDWqEgaJrUXaBRirWvhFxcTMvnO8kwzGeHSbePuK+P8KS
 aBl0kEM5gkmHaeM9spx//OuGEpRWG5fGURFHBCGeUcGhZ3yJWe7pLFj0+ovdFltp
 E3i7InfcbwRIAGmARsadUYYAxQoeY8Fw16johLHAIwbRI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgCncjeU7jhr071EPg--.4427S2;
 Sat, 02 Jan 2027 20:33:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: <netdev-bot+sinfo@kernel.org>
Cc: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
 <jacob.e.keller@intel.com>, <aleksander.lobakin@intel.com>,
 <maciej.fijalkowski@intel.com>, <andrew+netdev@lunn.ch>,
 <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <intel-wired-lan@lists.osuosl.org>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH net v2] i40e: validate DDP profile layout and section
 bounds
Date: Sat, 02 Jan 2027 20:33:24 +0800
Message-ID: <179889320436.16.13337680671642245820@163.com>
In-Reply-To: <179889248548.3287.443892517639325285@kernel.org>
References: <179870920765.26450.771106125160111900@163.com>
 <179889216755.16.4099989161284151507@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgCncjeU7jhr071EPg--.4427S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw48Xw17Cr4rXw43ArW5ZFb_yoWfKrX_uw
 1Fgw1qyF1DZwsF93W3AF4YqFWrXayUuFn2yr1qg3sIk34vyF47Ga9Ygr9Iv3WvqrWktF4x
 JwnIqanrXwsFkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUbna9DUUUUU==
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RXJCGs47pU0zAAA3p
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thank you for the automated feedback. Here is the missing information:

- Discovery: Found by a static analysis tool scan. It was not reported by a
  user or by syzbot.

- Runtime trigger: We have not triggered the issue at runtime. Our source
  analysis indicates that a malformed DDP profile can reach out-of-bounds
  reads and writes, but we have not run a KASAN reproducer or loaded a
  malformed package on hardware. v2 also addresses two 32-bit size_t
  overflow findings raised during review.

- Hardware/testing: The change was compile-tested only on x86_64 using an
  allmodconfig-style build with GCC 15.2; i40e_common.o and i40e_ddp.o
  compiled cleanly. It has not been tested on a physical i40e NIC, with real
  DDP firmware, or with a full kernel boot/link. A 32-bit build/runtime test
  was not performed.

These limitations were also recorded in the patch review materials. Please
let me know if further information is needed.

Thanks,
Shirong Zhao

