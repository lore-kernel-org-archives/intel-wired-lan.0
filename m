Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C27F606A691
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 16:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yMNSuct0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjEAtb5Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 29343807C9;
	Sat,  2 Jan 2027 16:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jT-NSWgdKdYo; Sat,  2 Jan 2027 16:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9BD838081B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798907421;
	b=lXbt9GGYkL3rkFPLm0GnluuWq5lmcJ6oCbzwEVUlfzUT5WAhtplgekyLYUUMwld6iucI
	 rphv69B6D2yI2ZW47Gw61tF1OYO+UdqZjJhsRQqNi6Y2trF9oJ99m9ocSv8oQNC4fsrOX
	 MTo+obIkz4j/vEoGVQORfymVh6fNfp+hQRYsbK7wsrRSZ5E/oSARdkrKidnXqeoI177Di
	 KQcXrMugFGjalC3E7m8HZ6VJnAL56YFyFwmJnjzCtYmRCnhQB51DII43Kq/NvhOVGQj2K
	 wJBVdLmDAwuDviG894KZF4M3ZNg87vXzsGzyOJ2sstMieJxAFDDbSU9qEDxDxnNK5bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798907421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rPHd3gNeD0OdrYkGOOlso9mJUlXpMV445RjG1hNswM4=;
	b=S9O5m1EPmE2qOMqDUaq9wPrVCYkLDNPTZV8hCwfQLsiidRrKfyjNm1Hwn0b01ZREBTgv
	 t4W+guDMY8fwt9iZEB2FGdtwTFKae09oPE0amhy1E3VU6knPFSwswbfv0j3xxpCpJKDlh
	 cKvNXQIwR7lGygvMz+61oJfXIVexmc0KwAVwMm31LEvzKB72rAufUQaD28KezC7LUI+JP
	 zpec4q8iTtHF7QMBF6qkQJscAQuBkq1QgRwpcpynShgXs/MkBK7GsZfR9VzTp56X3/IHV
	 ionWwEVlRXiffHRzMrtymFG8+hSQVTkU/dm1vC8IgyWZBZgnZtDArOfBks4UNX47Asg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798907421;
	bh=rPHd3gNeD0OdrYkGOOlso9mJUlXpMV445RjG1hNswM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yMNSuct0KsJMAJhxNpGYB5qHEWjBZq5YYu1u/is+PO9Pagmn0xE3mHpyrOjBcmxho
	 L1EwqwuVrP9ztc1p52wIrbvkSn57EukQAqpFgyBlcu5EefCMfETobZvgfvpxBQ9PuO
	 ci6HViaSEqI2Sam630VfFJEpZr8d0J2wwpS+1GSBMsxAXB40O8p6KQrwj12rTvEO/i
	 NQIxvzY/pq6A1gI9XhQ7MxCE2ncBDkZsdZivSuGTwug12y3RETAbSrExIMCpBWkKv+
	 pM8oV5ykUbUYmqpDWGxbNQTkYU4nsCN2U3mB5NooGJHIhsZ7Wo0p1vLGqxcODlm5zj
	 mAswZutdwko2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BD838081B;
	Sat,  2 Jan 2027 16:30:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CCAFC1A6
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 16:30:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B5FC2405FB
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 16:30:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pNMGB7Iy0R1F for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 16:30:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 18D1A405F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashal@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HjEAtb5Y
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 18D1A405F8
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 16:30:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 06FC460D6D;
 Sat,  2 Jan 2027 16:30:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4621F000CA;
 Sat,  2 Jan 2027 16:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798907418;
 bh=rPHd3gNeD0OdrYkGOOlso9mJUlXpMV445RjG1hNswM4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=HjEAtb5YYhWNJGHQ4VnDEVWtm03N5CmT3rHEf3dd9pITmC65YxG+0tWTXHD62alAs
 A5Kz3BBpvNp87IzFaPcN24wYf070xloYpSbBpwqrQU6rQNEzcZolmiVoACpl/XHRXj
 q/iPKYQBHAA8cff4qlLFQdykJEfPBPOwNp/Ylk2AlPNBS0YvQL2MTZgZNPCYwjJHCF
 3Iey9AJLe1ck241R7QU6V0QDIWkPLP+bPBoNmgRthGXrg9uovdiLdEfQcAJCdKUjUC
 AZf0/TeSs2KE6mEIsunioU54KZf9W6RPruOsqXuX581o52FWUfO35SJd5d1LVAfiir
 10lX1H/8Cwagg==
From: Sasha Levin <sashal@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>, stable@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Joshua Hay <joshua.a.hay@intel.com>,
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Kevin Berry <kpberry@google.com>, Brian Vazquez <brianvv@google.com>,
 Madhu Chittim <madhu.chittim@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Samuel Salin <Samuel.salin@intel.com>
Subject: Re: [PATCH 6.12] idpf: avoid calling get_rx_ptypes for each vport
Date: Sat,  2 Jan 2027 11:29:57 -0500
Message-ID: <2027-01-01-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230182527.1119071-1-rkolchmeyer@google.com>
References: <20261230182527.1119071-1-rkolchmeyer@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:25:25AM -0800, Robert Kolchmeyer wrote:
> commit 822cd0923344f03bb568f8a675fd1b955f9e858c upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
