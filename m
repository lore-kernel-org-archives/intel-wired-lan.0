Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD6F606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UHaaIGxc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeEe/G1k
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6069D80879;
	Sat,  2 Jan 2027 14:12:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ylcFIPrjq849; Sat,  2 Jan 2027 14:12:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A683880882
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899123;
	b=Klo5s+0Gc216RGzM0jyAT+u5ZEvlPgqpXfKAYpCy3zhl2EtTdefR/9uqgvI8jAw5vg8w
	 m6sAoB6mYuCeYCWHUNiv5b2Ro3BPx5bRQ70btsZYgOFhEBT2zQfCkpu7tgm66CBuYL4w9
	 WC2Iu3ysO7mCimKuIBZTVLDb3z3UyEwUNFNDrr0ddqHqgnPRqKJkEEESzMehyNUlUXGDz
	 tUc4zh2W31A9NtKpKf6zWJ1k+PZoTtszgpYxHdGaDtVDYE7QkJpge86yZux9tsVBI9wff
	 ceQUAImotx/srv6QZDgh9FaHXCgPQDFAH0yqWKIeQXa3ot/SPPr0YnF+UlBfhKvfZsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899123;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
	b=mJneqFnUxvFLuB//Tf7iWKCJt3Dr9XbGO3iA3mfOXbIHXakYBqTsmXt3DlViNDTJ0Wn3
	 JWcuYzZN3c6q7RqtSJhgay9cd9WOdto7iUpNVjsHYVkYDKFezfhI5OHl2hy4fcN7bYlpW
	 4dBSpeNZErueDmsTrTkCJf5EOcukS/7Id2ZNIo9getlUI5BLxbjY5+yE0dC4etjaNgxx6
	 g5zrYLkaVAaviruxGkx5zg6sXmFqaJ+RnWjj23wHr3LZBzDP+s2LcF0UOejDUn1PNWmS+
	 PI9qSj8oN8iVEd8Wf2TpA0T7Duf5S2qNk60RIdv2jtTpKK75d/reyiJ3FcnYZYuA7sA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XeEe/G1k";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899123;
	bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UHaaIGxcge43jJ2ok44OpR3MHh0Y0AOzBDZNLGgJNBWr/fjEy251rcn76CTGnanSI
	 uQaY4aJoF6fCmlwgZtU7H/LM9hQfwRGg+WSSR8tA89jkK0KEcmaMQljr9qmCOWoWEk
	 KVsuGQBHjEcg9JEqh2rWATXuX/aZtNKWi8wnnGiLtzlCr/OeV59junWtN1KH45LjQp
	 OxgE0MUyrQcypSOp12Kr6REtNhTgRm/5WfTJvMf6HTaeNyeAUTZt6Ilv19lr4stehM
	 sbA8pKO8Z/nY1Y2cGYrBQyxqQ7HDcBdHkZNllRKH0SLKsdIRoOuzy2ms1v6NOx4AA7
	 FSeX1RIxgpEBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A683880882;
	Sat,  2 Jan 2027 14:12:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 74C13D7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:28:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6648480827
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:28:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xhMTKgbLz9hW for <intel-wired-lan@lists.osuosl.org>;
 Fri,  1 Jan 2027 15:28:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 72D3E80807
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=omermetekaya0@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XeEe/G1k
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 72D3E80807
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 15:28:20 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so74643835e9.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 01 Jan 2027 07:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798817299; x=1799422099; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
 b=XeEe/G1k7QJO/UI/qXBQoCEwQnwyvM3gLCRW/vSMQAT1YJjSb8dS63JRteSy/WdqvX
 lmUkzWKofg/LNtmRotECbBLemruYHXMpPufjDgfTQ0D/VsODANGo/bWdOydtcIxZI22w
 PnIUyf8KGQQ8ocQkSWGPDZD6Onbgc/M9gV5X2qJPTffhyzCUsKW9b8rlrf9zX7go+ZVm
 LZLS+uaiwvGSycplC2cjB2DO9nXsC+AobNNR8A8vyNOoSvs0KefVWXFcUpmABnCWidjW
 QccVKr7ZZvGcjX65jTcFhOtKdavyjntofJC9SFUK1t8JjH4oyV5WPqFlM1ddE5wJLv3J
 AnXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798817299; x=1799422099;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WWe22AEiQPHEpIrcON8gsxO3V26uGYcDFPY7gz0x9X8=;
 b=as1uRR1Bsz6zNkF8zZ9y40YXWc/YdSxV6WxlvIOJBAwUznTIHS5mMX6gt9Sh/KOAX8
 FnWjc9o+7kjhNs0N57vo6/RZ2JQNZSowc6CtS0XcYFonQpiPhnHBUsflUEvwjqwS7fw/
 onDgn7rdVlUgdpiVB2s4JmJGq8/5k2TqvD4sBNu/um5ifAh35PqXHVNwlG9YEyHnLWLg
 hlx2Ml3cJLjT6vrwbfX43i7XIfcmMluC5Meyg3HP8x4B+giSOTZcD7nk6G1Twb0QSpwb
 nTUDrUUb+4q+okYytiBVGW39cb0rf55OHSbsHnmfstQKxWyUY0OLZbMEzL6xQuezWMWY
 9/0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEbF3j59m8/PbihGv1FdCJ9rSxGMmFrcqi7qF4idwUBIH6dO8bRoDoTsJcMG1H0zfA+bejlTK86BCQVqALsc/Y=@lists.osuosl.org
X-Gm-Message-State: AB4q+uENLXaubnlT5g3AOVD9cu7kuuCCjCEXoQDdSZr10vFAvOewnekK
 bxzhEsDLGcOIvwXrGhyZxauQwRjBqQd522HSx1WNTmebCElR/+Mnwy7Q
X-Gm-Gg: AZFdTZff+jGWr6aLIDmQkoDwbFDPyHZi92v6sId3VlP5YIcVX7zdX5S83na1FQHlOst
 +jowL9N5ml/Mc35XvLXfTcMsxQzETWC7K9466304Fre8lY8oDEVUbqyU0KnjqPj9pca2ip01eCq
 cY9TAdjnzZXOAVCWMq/0fzS/JmNFg2c9f7xxEormoF3QKSjooGbC5ss2JuQFRl2aSdduYMJbplf
 EZcpTWNICYVbvtx1h1yzKPJrd/TRtuRFEXNj5qxr9kYPFTv9eVlQRX/Y+HwMrLprXmIr2uT4Maz
 Y8O5YdipObDLyoQY1CzhHfTD2+589247U0McRB9fu9GV8OtzgUaNDbDfuFfNBQ86AJMNcGO6DCE
 hTtXekL1neLA/xRMYKvQA1Q4KaFZxyWvwpu5HWN/Bv1+c3/SWloas0M1hUC8yLvs6xrUPpHwH+o
 qK/h4kWzB2Y/oaz6t5FjoqXXJ3wQIoo6BwKkxbxL8qymsec5WNGYUF7h/FaPpffT404CJhpad6b
 RGPZSJvoPaOn/CtrqbUpKrUG1B2qIUq3asSFxJCkIhe/6Pku0ASy77G4UqVk1yjnGcYFihd2PZz
 bfuoFXIcdT1pXMd7SGCeRDrxEAVjtKGTb+QotJagMDtmsx5xyYuc5RpdaLWN
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bdcf85c8e6mr546811945e9.1.1798817298683; 
 Fri, 01 Jan 2027 07:28:18 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb4d445bdsm1033321335e9.4.2027.01.01.07.28.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 07:28:18 -0800 (PST)
Message-ID: <f01c9994-b9e1-4a3e-90f8-b6a021f5f37d@gmail.com>
Date: Fri, 1 Jan 2027 18:28:16 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ixgbe: do not handle VF IPsec requests without
 IPsec support
To: Shannon Nelson <sln@onemain.com>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
References: <20261231230849.516139-1-omermetekaya0@gmail.com>
 <656a091b-97e3-4ee6-9da0-f536e099adfd@onemain.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <656a091b-97e3-4ee6-9da0-f536e099adfd@onemain.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 1/1/27 02:32, Shannon Nelson wrote:
> On 12/31/26 15:07, Ömer Mete Kaya wrote:
>> adapter->ipsec is NULL if the security engine is disabled in the device
>> or if its tables could not be allocated. The VF SA requests do not check
>> that, so a trusted VF can crash the PF by sending IXGBE_VF_IPSEC_DEL.
>>
>> Reject the requests in this case.
>>
>> Found by Sashiko. Compile tested only.
>>
>> Fixes: eda0333ac293 ("ixgbe: add VF IPsec management")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> How to test: send IXGBE_VF_IPSEC_DEL from a trusted VF with adapter-
>> >ipsec == NULL
>>
>>   drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c b/drivers/
>> net/ethernet/intel/ixgbe/ixgbe_ipsec.c
>> index bd397b3d7dea..a1ffb4530f17 100644
>> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
>> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ipsec.c
>> @@ -883,7 +883,7 @@ int ixgbe_ipsec_vf_add_sa(struct ixgbe_adapter
>> *adapter, u32 *msgbuf, u32 vf)
>>       int err;
>>         sam = (struct sa_mbx_msg *)(&msgbuf[1]);
>> -    if (!adapter->vfinfo[vf].trusted ||
>> +    if (!ipsec || !adapter->vfinfo[vf].trusted ||
>>           !(adapter->flags2 & IXGBE_FLAG2_VF_IPSEC_ENABLED)) {
>>           e_warn(drv, "VF %d attempted to add an IPsec SA\n", vf);
>>           err = -EACCES;
>> @@ -988,7 +988,7 @@ int ixgbe_ipsec_vf_del_sa(struct ixgbe_adapter
>> *adapter, u32 *msgbuf, u32 vf)
>>       u32 pfsa = msgbuf[1];
>>       u16 sa_idx;
>>   -    if (!adapter->vfinfo[vf].trusted) {
>> +    if (!ipsec || !adapter->vfinfo[vf].trusted) {
>>           e_err(drv, "vf %d attempted to delete an SA\n", vf);
>>           return -EPERM;
>>       }
> 
> Much of this was written assuming that the only way particular functions
> were called was through a path that had already checked for the validity
> of adaptor->ipsec so as to not have a lot of pointless "check for NULL"
> instructions.  If this is a miss, are there any other misses that should
> be addressed?
> 
> You might look at how this is checked in other functions, such as the
> top of ixgbe_ipsec_vf_clear() which gets called by something that
> doesn't know if the ipsec field has been set up, and keep with the
> existing code style.
> 
> sln

Checked the other users of adapter->ipsec. They are
only reached after an SA was added or with the engine running, so the
two VF requests are the only ones I found. v2 will check at the top of
both functions, like ixgbe_ipsec_vf_clear(). BTW noticed that
IXGBE_VF_IPSEC_ADD always fails with -EINVAL, because xso.type is not
set. I will add a fix for that to v2.

regards,
Mete

