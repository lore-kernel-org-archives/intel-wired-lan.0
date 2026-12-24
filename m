Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E5C606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 13:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BRDgqwMf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 17E4C808C6;
	Thu, 24 Dec 2026 13:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NKVdJ08E0sKV; Thu, 24 Dec 2026 13:57:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B461B808C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120633;
	b=MeN38RPZa0u4aJK6zz8A0RRioU1fGRi81LmFCs6qWMTtI2RzRI3zCYrXJnDTjMDMkfPh
	 tVPcmn+XWPWYxyY3QGxFE3j7wcWnNP0JaVNH76CLC0rUmlXCynXLhzytFT50Y0iiybzNZ
	 nXvx6MOvwsyR362yx0hgXt2jnYLSzF9QPY58Hfx1r0G/5HOrg/nkLXDRFFqi40pszkMaC
	 zzoVFSbjqntxs7Anrye5ZxwsWqhmAnm2TmCyR5/7IVKK0N9BK1mDyWiOifgEOXUn79p49
	 vlqh0PvL2jtHj/+ueO2cx1v6hXDm20X+qzQ4RD34y4tKbtWEKwpUhbMHTE/MtVCiVtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120633;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 To:Cc:Subject:References:In-Reply-To:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NfkFVFrt+gVJdFinbm8QvHw4OK5sc0bHg7Rb5GbyWc8=;
	b=E4xrGRb0CzMqonCBb4q5pKkj2m2zLn13gmTJGHjJQnGPdNpXkcsGbOf/tZRIPw+jTg/4
	 Hwdk5yVIlRw1UWCTImDHWFu7G5BtDRJrFd05tDM554CGhSa7Oke4vU7k2+nukLFcPdysd
	 wn5BZQtYScO41TTryE1v+hxElG4J1Sv2aD9N8c5Dm9SJ1EnFW91+YujkL9Gyl0Mg2GLQv
	 8nRbgL2VWk1iqhccnbcDFUlLY7LVA/EydfHu2wpTVK21o5IbQg9CdhB00ty/juvv6W5c1
	 jrBpJ4cmTVHaHus+1Z72jx7xOvo1mlOUIhErjhbcaurf6Weo0+i6MIsL3l68cULg8jQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798120633;
	bh=NfkFVFrt+gVJdFinbm8QvHw4OK5sc0bHg7Rb5GbyWc8=;
	h=From:To:Cc:Subject:References:In-Reply-To:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BRDgqwMfH9UvBbbFyf4VquOk5iGuBdMZMemlgVenJftbHw+S4YNvjVky9ANA44KCi
	 nVlfx5c9WaW7/TnakLtwiKk1XTOzY6VIW28L5raVIPPDgFbCrrKvlq3Lbln5GIKjvm
	 Ic9veHsXvo0mALORHGv8tAxvf4I0Ps3MK+wodP9aRJPMY3Mqe7uxLKrQd9F/65dify
	 /SR9NGUMte/dnpDwCOUs60MihuHFVxwVyoLWDvhvCdONDTfelpx2TnbHkQ0nZRCaun
	 VlVX8QzB98YUZCmNNZDQDbNUnE9ipwckfegMRkfQpftuRk9WH6x7BfkJhAEUO1V2Mc
	 ezWsCBFBDhg9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B461B808C9;
	Thu, 24 Dec 2026 13:57:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC0E1D3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 07:49:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A2B1860B0C
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 07:49:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kdanNTmq4KUL for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 07:49:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E3DE5606D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=159.226.251.81
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=159.226.251.81;
 helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E3DE5606D6
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 07:49:00 +0000 (UTC)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowAAntF9dzixrEbbGAA--.18777S8;
 Thu, 24 Dec 2026 15:48:57 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kuba@kernel.org
Subject: Re: [PATCH net-next v2] ice: remove unused smp_mb__before_atomic() in
 ice_is_arfs_using_perfect_flow()
References: <179790806011.1290947.15861643170537249683@otcaix.iscas.ac.cn>
 <179809184239.179043.8846016813971340437@kernel.org>
In-Reply-To: <179809184239.179043.8846016813971340437@kernel.org>
Message-ID: <179809852538.2423894.14677375589586884381@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:48:57 +0800
X-CM-TRANSID: rQCowAAntF9dzixrEbbGAA--.18777S8
X-Coremail-Antispam: 1UD129KBjvdXoWrtrWxAFyfCF1UZrW8Gw4rZrb_yoWxZFb_C3
 yxKryDX3yUAF1vva1Y9w1IgrWvg3yfW34avrZ5ZwsxJw1kXFW8WFs3ur1vvr1Iyay8Cr9r
 KrsIqF45Ar1jyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbHxYjsxI4VWkCwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
 IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
 c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2
 IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv
 6xkF7I0E14v26r4j6r4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
 kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2
 z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4
 kS14v26r126r1DMxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kK
 e7AKxVWUAVWUtwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
 8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
 IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIx
 AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
 jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jFwZ7UUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Mailman-Approved-At: Thu, 24 Dec 2026 13:57:12 +0000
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for reviewing and for asking for testing. The v2 description has
the architecture behavior backwards. The generic SMP fallback is a full
barrier. In the arm64 SMP build with ICE=m and RFS_ACCEL=y, removing
smp_mb__before_atomic() removed a dmb ish from
ice_is_arfs_using_perfect_flow().

Static analysis flagged the use of that helper before atomic_read(). That
alone does not justify removing the barrier. I have not tested the
filter-profile change on a NIC. I will hold this patch until the ordering
requirements and hardware behavior are clear.

I used AI assistance to prepare the original patch and to recheck the
review feedback and draft this response.

